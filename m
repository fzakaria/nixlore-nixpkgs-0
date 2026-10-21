From: "ChrisW-B" <ChrisW-B@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trayscale: 0.19.0 -> 0.21.0
Date: Wed, 21 Oct 2026 19:13:54 +0000
Message-ID: <576958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576958
X-GitHub-Login: ChrisW-B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DeedleFake/trayscale/releases/tag/v0.21.0

Trayscale v0.19.0 is currently broken with the latest version of Tailscale in the nixos-unstable channel. Updating to v0.20.0 fixes this with version/hash changes and the change to using `install-data` instead of `install`, but v0.21.0 moves to purego based GTK bindings and therefore needs a PUREGOTK_LIB_FOLDER variable set for Nix.

This is my first time contributing to nixpkgs, please let me know if I'm doing anything wrong or stepping on any toes! I've tested this locally by using overrideAttrs like so https://git.chriswb.dev/chrisw-b/nix-config/src/commit/6497bdef426cc50c4ad43a8d759f485964f8ea6c/modules/features/trayscale.nix

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576958
base-commit: b6d359b383cdee30c8c452c399ac6249679f2fc9
