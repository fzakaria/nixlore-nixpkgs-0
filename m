From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Sun, 19 Apr 2026 09:32:59 +0000
Message-ID: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NiriMod is a GTK4/libadwaita GUI configurator for the [niri](https://github.com/YaLTeR/niri) Wayland compositor. It provides a visual interface for managing niri settings instead of hand-editing KDL configuration files, and talks to a running niri session via `niri msg` IPC.

Homepage: https://github.com/srinivasr/nirimod

Upstream has no tagged releases yet, so this is pinned to the latest `main` commit using the `0-unstable-<date>` versioning scheme.

Notes:
- Upstream `pyproject.toml` declares entry point `nirimod.main:main` but the module is actually `nirimod.__main__`; patched via `substituteInPlace` in `postPatch`.
- Upstream `pyproject.toml` metadata says `GPL-3.0-or-later` but the repo `LICENSE` file is MIT; using MIT here since the LICENSE file is the canonical source.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511328
base-commit: c38b9241eb6f786709454fa2ce5a112d3045f104
