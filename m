From: "lovistovis" <lovistovis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpvScripts.mpv-sub-select: init at 0-unstable-2025-04-04
Date: Thu, 12 Feb 2026 02:22:45 +0000
Message-ID: <489622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489622
X-GitHub-Login: lovistovis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes
Add new derivation mpvScripts.mpv-sub-select with myself as contributor

## Notes
Usage requires a config file at `~/.config/mpv/scripts-opts/sub-select.json`. This location can be changed using home-manager with `programs.mpv.scriptsOpts.sub_select.config = "path/to/config/dir/"`. The upstream project contains a default `sub-select.json`. Should this be placed at the default location somehow or is that up to home-manager/equivalent?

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (has no binaries)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489622
base-commit: a0809b5f35d2015a4ce34f115d7d68c99936e550
