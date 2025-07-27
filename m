From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.webtest-aiohttp: add aiohttp to dependencies
Date: Sun, 27 Jul 2025 09:21:38 +0000
Message-ID: <428805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428805
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, this package fails to build with doCheck = false.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `e1391ef11b6b2b59162cca4498c74f54e60a34d5`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- swh

  :white_check_mark: 49 packages built:

- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.aiohttp-utils
- python312Packages.aiohttp-utils.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python312Packages.swh-auth
- python312Packages.swh-auth.dist
- python312Packages.swh-core
- python312Packages.swh-core.dist
- python312Packages.swh-export
- python312Packages.swh-export.dist
- python312Packages.swh-journal
- python312Packages.swh-journal.dist
- python312Packages.swh-objstorage
- python312Packages.swh-objstorage.dist
- python312Packages.swh-scanner
- python312Packages.swh-scanner.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.swh-storage
- python312Packages.swh-storage.dist
- python312Packages.swh-web-client
- python312Packages.swh-web-client.dist
- python312Packages.webargs
- python312Packages.webargs.dist
- python312Packages.webtest-aiohttp
- python312Packages.webtest-aiohttp.dist
- python313Packages.aiohttp-apispec
- python313Packages.aiohttp-apispec.dist
- python313Packages.aiohttp-utils
- python313Packages.aiohttp-utils.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.webargs
- python313Packages.webargs.dist
- python313Packages.webtest-aiohttp
- python313Packages.webtest-aiohttp.dist
- tribler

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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428805
base-commit: b8c5a1dbfc7f161e58bf08546945a54a88b22294
