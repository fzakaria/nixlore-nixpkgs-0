From: "ghbrown" <ghbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] komorebi: fix by moving to webkitgtk_4_1
Date: Wed, 25 Mar 2026 19:34:32 +0000
Message-ID: <503484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503484
X-GitHub-Login: ghbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Komorebi used `webkitgtk_4_0` and hence was marked broken in #450065.
This is fixed here by using `webkitgtk_4_1` and patching the meson.build to look for this instead.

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
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503484
base-commit: f3c7b6de29d08ee4bb90ce91c2759a437255ea91
