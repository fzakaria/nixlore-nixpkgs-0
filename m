From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vatprism: 0.3.5 -> 0.3.6
Date: Thu, 20 Nov 2025 09:04:18 +0000
Message-ID: <463418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463418
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marvk/vatprism/compare/refs/tags/v0.3.5...refs/tags/v0.3.6
https://github.com/marvk/vatprism/raw/refs/tags/v0.3.6/CHANGELOG.md
https://github.com/marvk/vatprism/releases/tag/v0.3.6

This also enables proper inheritance of the patch phase hooks for `maven.buildMavenPackage`.
It has been verified that this does not affect `mvnHash` for the following packages:
+ apgdiff
+ dependency-track
+ filius
+ global-platform-pro
+ jol
+ jugglinglab
+ openrefine
+ scenebuilder
+ sqlline

#457852

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463418`
Commit: `aa39bb3bf8813ed97314564dba10c8feb23481b9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vatprism

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vatprism

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463418
base-commit: fad0870a689210ac3989dd4582b9781e75b6325e
