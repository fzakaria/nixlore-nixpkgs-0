From: "kitsunoff" <kitsunoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] talm: init at 0.22.1
Date: Sun, 08 Feb 2026 10:46:25 +0000
Message-ID: <488273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273
X-GitHub-Login: kitsunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add talm, a tool for managing Talos Linux clusters via GitOps approach.

This package includes shell completions for bash, fish, and zsh, which work correctly starting from version 0.22.1 thanks to a fix that skips config loading for completion subcommands.

I'm using talm to manage Talos Linux infrastructure and would like to help maintain this package.

## Package Information

- **Homepage**: https://github.com/cozystack/talm
- **Description**: Manage Talos Linux the GitOps way
- **License**: Apache-2.0
- **Version**: 0.22.1

## Changes

- Initialize talm package at version 0.22.1
- Added shell completions for bash, fish, and zsh
- Added \`passthru.updateScript\` using \`nix-update-script\` for automatic updates
- Added kitsunoff as maintainer

## Changelog

https://github.com/cozystack/talm/releases/tag/v0.22.1

## Things done

- Built on platform:
  - [x] x86_64-darwin
  - [ ] aarch64-linux
  - [ ] x86_64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at \`passthru.tests\`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [ ] Ran \`nixpkgs-review\` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
  - [x] Verified shell completions are installed correctly in \`./result/share/\`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488273
base-commit: aed908399ec0029e5ac0697563ae194d3c690bca
