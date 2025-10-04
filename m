From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] github-mcp-server: 0.15.0 -> 0.17.1, add logger as maintainer
Date: Sat, 04 Oct 2025 22:28:01 +0000
Message-ID: <448658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448658
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR updates GitHub's official MCP Server from version 0.15.0 to 0.17.1 and adds `logger` as a maintainer. The package is actively used and this update provides bug fixes and new features from the upstream release.

This version removes the `update_project_item` tool that was causing issues with input schema validation, improving stability.

## Changes

- Updates `github-mcp-server` from version `0.15.0` to `0.17.1`
- Updates the source hash for the new version
- Updates the `vendorHash` for Go modules
- Adds `logger` as a maintainer
- Adds update script for automated future updates

## Testing

- [x] Package builds successfully on x86_64-linux
- [x] Version check passes (`github-mcp-server --version` reports correct version)
- [x] All tests pass
- [x] `treefmt` formatting applied
- [x] `nixpkgs-review` shows no package rebuilds

## Dependencies

This PR depends on #448384 (maintainer update from `realsnick` to `logger`) and should be merged after that PR.

## Checklist

- [x] Built on NixOS
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside `nixos/tests`)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448658
base-commit: 3adb965163682bb0370519ca657a2c5b21797b47
