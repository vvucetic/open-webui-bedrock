#!/usr/bin/env zsh
set -euo pipefail

source ~/.zshenv

PROFILE="Constructor_Workloads_Prod_Prod.LandingZoneAdministratorAccess"

if [ $# -eq 0 ]; then
  assume "$PROFILE" --exec "docker compose up"
else
  assume "$PROFILE" --exec "docker compose up $*"
fi
