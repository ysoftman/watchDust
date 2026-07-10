#!/usr/bin/env bash
# .env 를 source 해 secret 을 app.yaml 에 머지(app.deploy.yaml)해 GAE 에 배포한다.
set -euo pipefail
cd "$(dirname "$0")"

[ -f .env ] || {
    echo ".env 파일이 없습니다"
    exit 1
}
. .env

trap 'rm -f app.deploy.yaml' EXIT
cp app.yaml app.deploy.yaml
cat >>app.deploy.yaml <<zzz
env_variables:
  WATCHDUST_SLACKAPI_TOKEN: "$WATCHDUST_SLACKAPI_TOKEN"
  WATCHDUST_OPENAPIAIRKOREA_SERVICE_KEY: "$WATCHDUST_OPENAPIAIRKOREA_SERVICE_KEY"
zzz

gcloud app deploy app.deploy.yaml "$@"
