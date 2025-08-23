From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] lxde: various updates / cleanup
Date: Sat, 23 Aug 2025 07:38:24 +0000
Message-ID: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `github` upstream:
  `lxde.lxrandr`, `lxde.lxpanel`, `lxde.lxappearance`, `libfm`, `menu-cache`

- updates:
  - `lxde.lxrandr`: `0.33.2` -> `0.33.3` (2019 -> 5 month ago)
  - `lxde.lxpanel`: `0.10.1` -> `0.11.1` (2021 -> April 2025)
  - `lxde.lxappearance`: `0.6.3` -> `0.6.4` (2017 -> March 2025)
  - `libfm`: `1.3.2` -> `1.4.0` (2021 -> Feb 2025)
  - `menu-cache`: `1.1.0` -> `1.1.1` (2017 -> Feb 2025)
  - `lxde.lxmenu-data`: `0.1.5` -> `0.1.6` (2016 -> Jul 2024)
  - `lxde.lxsession`: `0.5.5` -> `0.5.6` (2020 -> Avril 2025)

To consider:
- *Should we set gtk3 by default for all lxde derivations?*
- *Should we move `lxde.*` to pkgs/by-name?*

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/436105
base-commit: afe35aa78301b3a5b7358545df1d7fdfffc24f7a
