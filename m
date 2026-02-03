From: "OpalAayan" <OpalAayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] snappy-switcher: init at 2.0
Date: Tue, 03 Feb 2026 21:44:31 +0000
Message-ID: <486697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486697
X-GitHub-Login: OpalAayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snappy-switcher: init at 2.0

This PR introduces `snappy-switcher` version 2.0, a new Wayland-native window switcher designed primarily for the Hyprland compositor.

**Package Description:**
Snappy Switcher is a fast, keyboard-driven Alt+Tab replacement written in C. It features Most Recently Used (MRU) sorting, context-aware window grouping (by workspace and class), and custom styling via INI themes. It relies on standard Wayland protocols (`wlr-layer-shell`, `wlr-foreign-toplevel`) and Hyprland IPC.

**Homepage:** https://github.com/OpalAayan/snappy-switcher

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
GitHub: https://github.com/NixOS/nixpkgs/pull/486697
base-commit: 535a1f809c006e2e48145d21ad29f0974b7ec459
