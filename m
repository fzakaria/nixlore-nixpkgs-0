From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [25.05] weaviate: 1.30.2 -> 1.30.23
Date: Mon, 29 Dec 2025 14:15:13 +0000
Message-ID: <475054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475054
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-67819 and CVE-2025-67818.
https://weaviate.io/blog/weaviate-security-release-november-2025

Changes:
https://github.com/weaviate/weaviate/releases/tag/v1.30.23
https://github.com/weaviate/weaviate/releases/tag/v1.30.22
https://github.com/weaviate/weaviate/releases/tag/v1.30.21
https://github.com/weaviate/weaviate/releases/tag/v1.30.20
https://github.com/weaviate/weaviate/releases/tag/v1.30.19
https://github.com/weaviate/weaviate/releases/tag/v1.30.18
https://github.com/weaviate/weaviate/releases/tag/v1.30.17
https://github.com/weaviate/weaviate/releases/tag/v1.30.16
https://github.com/weaviate/weaviate/releases/tag/v1.30.15
https://github.com/weaviate/weaviate/releases/tag/v1.30.14
https://github.com/weaviate/weaviate/releases/tag/v1.30.13
https://github.com/weaviate/weaviate/releases/tag/v1.30.12
https://github.com/weaviate/weaviate/releases/tag/v1.30.11
https://github.com/weaviate/weaviate/releases/tag/v1.30.10
https://github.com/weaviate/weaviate/releases/tag/v1.30.9
https://github.com/weaviate/weaviate/releases/tag/v1.30.8
https://github.com/weaviate/weaviate/releases/tag/v1.30.7
https://github.com/weaviate/weaviate/releases/tag/v1.30.6

Not-cherry-picked-because: unstable is using the 1.33.x branch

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475054`
Commit: `c1504089516cae7029b196f3cf560db2399e96cc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- weaviate

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475054
base-commit: b93bc3b00ae6364160aa76b00de4c5cc4d0fea4a
