From: "gusjengis" <gusjengis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] hyprlog: init at 0.1.0
Date: Wed, 14 Jan 2026 05:24:00 +0000
Message-ID: <479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a package.nix for [hyprlog](https://github.com/gusjengis/hyprlog/).

This installs two binaries, hyprlog and hyprlogd.
hyprlogd: Records changes in window focus in CSV files.
hyprlog: CLI, reads CSV files and generates an activity report consisting of a unicode timeline(s) and a table.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479935
base-commit: 1dc0decc3133372e698f06f3fb0533994d1ab754
