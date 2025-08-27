From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nss_esr: 3.101.2 -> 3.112.1
Date: Wed, 27 Aug 2025 02:39:27 +0000
Message-ID: <437365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437365
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_103.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_104.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_105.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_106.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_107.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_108.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_109.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_110.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_111.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_112.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_112_1.rst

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
GitHub: https://github.com/NixOS/nixpkgs/pull/437365
base-commit: 93cbb748cccf274c890f543f059d1a31bbe932e1
