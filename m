From: "hadal84" <hadal84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clash-verge-rev: add aarch64-darwin support
Date: Sat, 30 May 2026 18:31:27 +0000
Message-ID: <526070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526070
X-GitHub-Login: hadal84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added Darwin build dependencies and modified post build hooks for Clash Verge Rev to enable compilation on macOS.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ x ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ x ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526070
base-commit: b692cc2339836b8c5b5cc2b9d6799a298d7e0f75
