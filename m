From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Sat, 04 Oct 2025 23:07:26 +0000
Message-ID: <448674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR updates hyprutils from version 0.8.4 to 0.10.0 and adds `logger` as a maintainer. hyprutils is a small C++ library for utilities used across the Hypr* ecosystem, which is essential for Hyprland functionality.

The package is actively used by Hyprland users and this update provides bug fixes and new features from the upstream release.

## Changes

- Updates `hyprutils` from version `0.8.4` to `0.10.0`
- Updates the source hash for the new version
- Adds `logger` as a maintainer

## Testing

- [x] Package builds successfully on x86_64-linux
- [x] Tested dependent package `hyprlock` builds successfully with new version
- [x] `nix fmt` formatting applied (0 changes needed)
- [x] Dependencies show hyprutils version 0.10.0 is detected correctly

## Release Notes

From [hyprutils v0.10.0](https://github.com/hyprwm/hyprutils/releases/tag/v0.10.0):
- Fix scale() on some systems (fixes region fuckup from 0.9.0)
- Performance boost to pointer architecture 
- Breaks ABI (hence version bump)
- Memory control blocks are now type agnostic

## Checklist

- [x] Built on NixOS
- [x] Tested compilation of dependent packages (hyprlock, hyprlang, etc.)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)

## Changelog

Updates to the latest version of hyprutils which provides improved utilities for the Hyprland ecosystem, including important bug fixes and performance improvements.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448674
base-commit: 8cb81775aa332e9ad9f9a005429408fef1050eea
