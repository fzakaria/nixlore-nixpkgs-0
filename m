From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] treewide(by-name): set missing meta.homepage
Date: Sun, 23 Nov 2025 23:18:58 +0000
Message-ID: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's frustrating, when you search for a package on https://search.nixos.org and the package has no homepage set up. This PR is supposed to bring justice to these packages.

Welp, most of them, since not every project kept its homepage:
- [arkpandora_ttf](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ar/arkpandora_ttf/package.nix): the original homepage is dead, and Wayback copies only contain a short description or nothing[^1]
- [beecrypt](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/beecrypt/package.nix): the homepage is still [WIP](https://beecrypt.sourceforge.net/), probably has been for 12 years since the last code update
- [bfr](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bf/bfr/package.nix): "no_homepage" in [Portage](https://packages.gentoo.org/packages/app-misc/bfr), can't be deduced from the src URL (which still works btw)
- cl-launch: the [source repo](https://gitlab.common-lisp.net/xcvb/cl-launch) has no Readme
- combinatorial_designs was discontinued: sagemath/sage#39631; cc @7c6f434c @timokau @collares

[^1]: https://web.archive.org/web/20180523112434/ostatic.com/arkpandorafonts/, https://web.archive.org/web/20180624023644/http://ostatic.com/arkpandorafonts/, https://web.archive.org/web/20220729033152/ostatic.com/arkpandorafonts/

## TODO
- group edits alphabetically

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/464410
base-commit: 18bba53ec856eb0795d0c8bdd75cff05278be114
