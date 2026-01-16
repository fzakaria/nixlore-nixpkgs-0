From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gh-review-conductor: init at 1.3.0
Date: Fri, 16 Jan 2026 15:33:27 +0000
Message-ID: <480733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480733
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: GitHub CLI extension to apply PR review comments and suggestions directly to your local code.

**Package**: gh-prreview v1.3.0
**Homepage**: https://github.com/gh-tui-tools/gh-review-conductor
**License**: Apache 2.0

## Description

gh-review-conductor is a GitHub CLI extension that allows developers to manage PR reviews entirely from the terminal, including:
- Listing and browsing review comments
- Previewing and applying review suggestions interactively or in batch mode
- Resolving comment threads
- Replying to comments
- Optional AI-assisted application for challenging cases

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See nixpkgs-review usage.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

## Additional Notes

- Package uses modern `finalAttrs` pattern
- Tests disabled (require GitHub authentication and network access)
- Includes automatic update script via `nix-update-script`
- Maintainers: @vdemeester @chmouel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480733
base-commit: 62b0aa543133a625545871c3975fdf32352f8e6a
