From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lact: 0.9.1 -> 0.10.0
Date: Sun, 16 Aug 2026 09:57:44 +0000
Message-ID: <553272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553272
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Updated `lact` from `0.9.1` to `0.10.0`.
Closes #552950

Diff: https://github.com/ilya-zlobintsev/LACT/compare/v0.9.1...v0.10.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
  - [x] Ran `nixpkgs-review` on this PR.
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553272
base-commit: c924c21d1abafdad2c0943ab71556883c5517371
