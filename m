From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libptytty: update src url
Date: Fri, 13 Mar 2026 16:39:10 +0000
Message-ID: <499606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499606
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of writing, http://dist.schmorp.de/libptytty/ redirects to https://www.anthropic.com//<random number>

This commit changes the src url to github/yusiwen/libptytti, specifically the commit labeled '2.0'. The sha256sum of lib/libptytty.so.0 remains unchanged (`9aa6bd7816568e6e58cecd26e93e2e922852b9b33e9bf5a5057001c7324e4db6`).

Guix is also using this upstream: https://codeberg.org/guix/guix/src/commit/3ec1e8297d651bf667fe0d89dbee327c2758d6b7/gnu/packages/terminals.scm#L145, I also checked Arch & Debian - their source url hasn't changed as far as I can tell.

According to TWM, dist.schmorp.de/libptytty was still fine on 2026-02-16: https://web.archive.org/web/20260216120357/https://dist.schmorp.de/libptytty/, so the current redirect to anthropic.com must've happened fairly recently.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/499606
base-commit: 3491f67382810a966ef04ba31bf34bc4ad08e56f
