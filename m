From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libsmartcols: drop in favor of util-linux
Date: Wed, 03 Sep 2025 20:28:23 +0000
Message-ID: <439967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439967
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled upon it while triaging some vulnerabilities of `util-linux`. Our `libsmartcols` is built from an old source mirror of `util-linux`. It does not seem we have a good reason for keeping the `libsmartcols` directly anymore.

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439967`
Commit: `2e5056421265a5ff704fabb7fe7747bfd50b23d4`

---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- microdnf
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439967
base-commit: 00d0e3d739bca0e7732f1182fb36323a394798f0
