From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lix: 2.95.2 -> 2.95.3
Date: Tue, 08 Sep 2026 21:28:02 +0000
Message-ID: <559191.c5592109669@nixpkgs.nixlore.dev>
In-Reply-To: <559191@nixpkgs.nixlore.dev>
References: <559191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559191#issuecomment-5592109669
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 559191 --additional-package lixPackageSets.lix_2_95.lix.tests.misc --additional-package lixPackageSets.lix_2_95.lix.tests.installer`
Commit: [`6cf20e6351ed57da89d7e8902ca47151d000be96`](https://github.com/NixOS/nixpkgs/commit/6cf20e6351ed57da89d7e8902ca47151d000be96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cf20e6351ed57da89d7e8902ca47151d000be96..pull/559191/head))
Merge: [`3ecbd1d79897fc5a2743fdfd1f2b57789b0ebd91`](https://github.com/NixOS/nixpkgs/commit/3ecbd1d79897fc5a2743fdfd1f2b57789b0ebd91)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/34279268421/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/m7d62b8gx0mxlwvkmkg241lp2arbzmba-lix-2.95.3-man \
  /nix/store/1lcbm3hzdqfbba7l676p8phs3k5i05bb-nix-direnv-3.2.0 \
  /nix/store/xfmk3zv4xrdq17hvy9c2vzaypvcwshnl-lix-static-x86_64-unknown-linux-musl-2.95.3-dev \
  /nix/store/x3ndxq5jlbpq01qgd778dsd5mzy8slcr-nix-init-0.3.6 \
  /nix/store/nyf4akrwikzfjx4s5izl6wnpjlfgw8js-nixos-rebuild-ng-26.11-dist \
  /nix/store/jn1ad6sq1ixg41sfd0f48wjn8lc783wx-lix-2.95.3-doc \
  /nix/store/v55diblpnh910n4yx2az9yyf7695hwhi-nix-serve-ng-1.1.0-unstable-2026-03-26 \
  /nix/store/njlrz6s3pphzs5dhan4bywqymkgi9jz9-nixpkgs-review-3.9.0 \
  /nix/store/8s1a7kmsr4v8hq7bmgxpp31857fwqhlw-nixpkgs-review-3.9.0-dist \
  /nix/store/dhf3wgb7p77hv24s5awjryy3nkdwnfdc-vm-test-run-lix-misc \
  /nix/store/z99gmwc0r0894djwv0l2g64jyvdicy7q-lix-2.95.3-debug \
  /nix/store/xczjjzqbmkn4a35cqpcjp2pk0mw4fjnl-lix-2.95.3-dev \
  /nix/store/7rz6fa8b0iwwcdb8whaq8zm9q592pa6h-nixpkgs-review-3.9.0-dist \
  /nix/store/r87y1x2mhfr5v83x771mnxkb5ak5jd9d-lix-static-x86_64-unknown-linux-musl-2.95.3 \
  /nix/store/zp6px4m2r7mfdnjahyp2ri9nlnw4i9wy-lix-2.95.3-devdoc \
  /nix/store/35kd4vfzk4w8czri5fjr1zhdzyspww0z-nix-update-1.16.0 \
  /nix/store/qjzskj5cwggsn27ykxpp1w75ib0ls9vg-nix-serve-ng-1.1.0-unstable-2026-03-26 \
  /nix/store/pqbcksh4zam4bvffrgmill4zn3lilpgf-nix-fast-build-2.0.2-dist \
  /nix/store/i4vx76f0r2dp6z3bkqs1qvksng7xq9xn-vm-test-run-installer-simple \
  /nix/store/x4a5l66cigqs90m39syvms0363ssdsnb-nixos-rebuild-ng-26.11 \
  /nix/store/19q8cq8ly31f56d90hv9ymrr2gf1gd4l-nix-update-1.16.0-dist \
  /nix/store/iq88gr8s1bypy9y68mlxnxx1f8f6wrwz-lix-2.95.3 \
  /nix/store/99qnx3n7pr474rczb35kmdjfxjfzazqv-nix-fast-build-2.0.2 \
  /nix/store/xs9bi5w7m4w8jix8gm9vggzvf5z70a5x-nixpkgs-review-3.9.0 \
  /nix/store/dy0ywb0sa8jskh3jbc1vzxffq29fyshg-nix-du-1.2.4 \
  /nix/store/7z85h4dinczja8ag97rzlfxwm6ighdp8-nil-2026-07-23 \
  /nix/store/jfy37iyh2v7p4yv7fx9afmrsyrr956kx-nix-eval-jobs-2.95.3 \
  /nix/store/i1d3bm9nas9v69if9vzqgkj0gf69f1js-nix-serve-ng-1.1.0-unstable-2026-03-26-doc \
  /nix/store/smhx1sskz3n5gp7906r914y3b5bar3x7-nixos-anywhere-1.13.0 \
  /nix/store/zg7siqd05x1lv3p4safw27fgy17p0rxr-nurl-0.4.1 \
  /nix/store/8qyd1mq9nlf2z35isjnwd0d0q6vbky7x-nix-serve-ng-1.1.0-unstable-2026-03-26 \
  /nix/store/331fxvphyn0v18jpb0f61cjif4j9i6hn-colmena-0.4.0
```
---
### `x86_64-linux`
:white_check_mark: 20 packages built:

- haskellPackages.nix-serve-ng
- lix (lixPackageSets.latest.lix, lixPackageSets.lix_2_95.lix, lixPackageSets.stable.lix)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena, lixPackageSets.stable.colmena)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil, lixPackageSets.stable.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv, lixPackageSets.stable.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du, lixPackageSets.stable.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs, lixPackageSets.stable.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng, lixPackageSets.stable.nix-serve-ng)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nixos-anywhere (lixPackageSets.lix_2_95.nixos-anywhere, lixPackageSets.stable.nixos-anywhere)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl, lixPackageSets.stable.nurl)
- lixPackageSets.lix_2_95.lix.tests.installer
- lixPackageSets.lix_2_95.lix.tests.misc
- lixStatic
- nix-serve-ng
