From: "Dichgrem" <Dichgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cool-retro-term: 1.2.0 -> 2.0.0-beta1
Date: Fri, 20 Mar 2026 02:53:27 +0000
Message-ID: <501506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501506
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cool-retro-term: 1.2.0 -> 2.0.0-beta1

Upstream has released 2.0.0-beta1 which migrates from Qt5 to Qt6 and
replaces the external qmltermwidget dependency with an in-tree fork as
a git submodule. See upstream changelog:
https://github.com/Swordfish90/cool-retro-term/releases/tag/2.0.0-beta1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501506
base-commit: b963f9244dfb52f5970f08e356bb7a4114dca976
