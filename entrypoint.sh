#!/bin/sh
set -e

AUTO_RUN_MIGRATIONS=$(echo "${AUTO_RUN_MIGRATIONS:-false}" | tr '[:upper:]' '[:lower:]')

case "$AUTO_RUN_MIGRATIONS" in
  true|1|yes)
    echo "Rodando migrações..."
    python manage.py migrate --noinput
    ;;
  *)
    echo "AUTO_RUN_MIGRATIONS desativado, pulando migrações."
    ;;
esac

exec "$@"