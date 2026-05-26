From: "avosirenfal" <avosirenfal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fontconfig: add support for aliases
Date: Tue, 26 May 2026 23:24:22 +0000
Message-ID: <524628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524628
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds support for configuring fontconfig `<alias>` blocks, see freedesktop documentation [here](https://www.freedesktop.org/software/fontconfig/fontconfig-user.html) or archlinux summary [here](https://wiki.archlinux.org/title/Font_configuration#Alias).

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524628
base-commit: 907350b66cce664b0937c4473aae1dca92b27680
