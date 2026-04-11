From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] maski: init at 0.1.0
Date: Sat, 11 Apr 2026 11:47:11 +0000
Message-ID: <508945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508945
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maski is an interactive TUI for the `mask` task runner. It lets you
browse and run maskfile commands with fuzzy search, hierarchical
navigation, and a rich markdown preview panel (rendered via the
bundled md4x C library — fetched as a git submodule).

Upstream: https://github.com/ManUtopiK/maski

I am the upstream author of maski and also adding myself as the
maintainer in this PR.

---

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For new packages please match the [nixpkgs review checklist](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
- [x] Tested, as applicable:
  - [x] `nix-build -A maski` from a clean checkout
  - [x] `./result/bin/maski --help` runs
  - [x] `cargoCheckHook` unit tests pass (2/2)
- [x] Tested basic functionality of the package
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508945
base-commit: a9e674e527c37d4586c6938ea4eba0c954376331
