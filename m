From: "fvj" <fvj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mochi: 1.18.11 -> 1.20.5
Date: Wed, 17 Dec 2025 14:51:13 +0000
Message-ID: <471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471687
X-GitHub-Login: fvj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary:
- bump `mochi` version from 1.18.11 to 1.20.5
- fix the `url` for `fetchurl`, the old URL 404s for any release, incl. the currently set version.

Changelogs:
- [`1.18.12`](https://mochi.cards/changelog/#1.18.12)
- [`1.18.13`](https://mochi.cards/changelog/#1.18.13)
- [`1.19.1`](https://mochi.cards/changelog/#1.19.1)
- [`1.19.2`](https://mochi.cards/changelog/#1.19.2)
- [`1.19.3`](https://mochi.cards/changelog/#1.19.3)
- [`1.19.4`](https://mochi.cards/changelog/#1.19.4)
- [`1.19.5`](https://mochi.cards/changelog/#1.19.5)
- [`1.19.6`](https://mochi.cards/changelog/#1.19.6)
- [`1.19.7`](https://mochi.cards/changelog/#1.19.7)
- [`1.20.5`](https://mochi.cards/changelog/#1.20.5) (*for some reason, there's no changelog entries between `1.19.7` and `1.20.5`*)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] ~~aarch64-linux~~
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] ~~[NixOS tests] in [nixos/tests].~~
  - [ ] ~~[Package tests] at `passthru.tests`.~~
  - [ ] ~~Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.~~
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. (*as far as I can tell?*)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/471687
base-commit: de4c35c5f2dfc7fa22f6c84ceeeb30a6042f894e
