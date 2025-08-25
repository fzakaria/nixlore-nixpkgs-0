From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nasin-nanpa: 3.1.0 -> 4.0.2
Date: Mon, 25 Aug 2025 15:39:04 +0000
Message-ID: <436804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436804
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates [`nasin-nanpa`](https://github.com/etbcor/nasin-nanpa) to latest stable version: https://github.com/etbcor/nasin-nanpa/releases/tag/n4.0.2

### Help wanted:

Original text:

> Since the last packaged version, `nasin-nanpa` has started shipping two additional font files:
> - [`nasin-nanpa-${version}-Helvetica.otf`](https://github.com/etbcor/nasin-nanpa/releases/download/n4.0.2/nasin-nanpa-4.0.2-Helvetica.otf)
> - [`nasin-nanpa-${version}-UCSUR.otf`](https://github.com/etbcor/nasin-nanpa/releases/download/n4.0.2/nasin-nanpa-4.0.2-UCSUR.otf)
>
> These files should be packaged as well, but I'm not sure whether these should be separate derivations or be bundled into this derivation, and would appreciate some thoughts on this. ~~I assume it's the latter, but in this case I'm not sure how to "idiomatically" fetch multiple files in the derivation. This can be done in a separate PR.~~
>
> EDIT: Since both the base font and the `UCSUR` version provide a font with the exact same name (`nasin-nanpa`) (and thus conflict), and the `Helvetica` version provides a font intended to shadow another font (`Helvetica`), these files should almost certainly not be packaged into the same derivation. I'll open separate PRs for them.

I have now created PRs for the respective font variants:
- https://github.com/NixOS/nixpkgs/pull/436816
- https://github.com/NixOS/nixpkgs/pull/436817

I also added myself as a maintainer of this package in order to match with the packages created in the PRs above.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/436804
base-commit: 468170bb67a1f89dcaf4a1a65e137ec315697e6c
