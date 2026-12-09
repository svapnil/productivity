#!/bin/bash
cd "$(dirname "$0")" || exit 1

cp -r hammerspoon/. ~/.hammerspoon && echo "Copied Hammerspoon files."

if command -v hs >/dev/null 2>&1; then
  # Reloading kills the CLI's message port, so hs exits with an error even on success.
  hs -c "hs.reload()" >/dev/null 2>&1
  sleep 1
  if hs -c "return 'ok'" >/dev/null 2>&1; then
    echo "Reloaded Hammerspoon."
  else
    echo "Couldn't confirm reload, please reload Hammerspoon through the application."
  fi
else
  echo "hs CLI not found, please reload Hammerspoon through the application."
fi
