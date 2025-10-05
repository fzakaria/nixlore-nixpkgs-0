From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] broot: 1.49.1 -> 1.50.0
Date: Sun, 05 Oct 2025 00:02:22 +0000
Message-ID: <448689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448689
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates broot from version 1.49.1 to 1.50.0, the latest stable release.

## Changes

- Update version to 1.50.0
- Update src and cargoHash for new version
- Remove 'trash' buildFeature as it's no longer available in 1.50.0
- Remove 'withTrash' parameter as trash functionality is now platform-dependent

## Upstream Changes

From the [v1.50.0 release notes](https://github.com/Canop/broot/releases/tag/v1.50.0):
- Big text files now only partially loaded for initial display, remaining being done in background
- Better support of kitty image protocol over tmux, ssh or unknown terminals
- "trash" compilation feature removed: trash related features are built depending on the platform
- Build chain revised with future official Mac binary releases
- Fix crash on double unstage of last entry in stage panel
- Fallback to transparent background for text preview when the skin specifies nothing

## Testing

- [x] Package builds successfully on x86_64-linux
- [x] Version check passes (`broot --version` reports correct version)
- [x] Basic functionality tested
- [x] `nix fmt` applied

## Checklist

- [x] Built on NixOS
- [x] Tested basic functionality of binary
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448689
base-commit: 0ad7a9f5a5629b51e19d96ff5c4663b66caa4d55
