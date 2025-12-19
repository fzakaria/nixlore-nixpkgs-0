From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: 2.5.2 -> 2.5.3
Date: Fri, 19 Dec 2025 22:04:29 +0000
Message-ID: <472516.c3676796304@nixpkgs.nixlore.dev>
In-Reply-To: <472516@nixpkgs.nixlore.dev>
References: <472516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472516#issuecomment-3676796304
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472516`
Commit: [`6626d14ed353e250875fd0700d0c5e44ee96419e`](https://github.com/NixOS/nixpkgs/commit/6626d14ed353e250875fd0700d0c5e44ee96419e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6626d14ed353e250875fd0700d0c5e44ee96419e..pull/472516/head))
Merge: [`22619de3be4768d9d32c0ccac668b53822d5018f`](https://github.com/NixOS/nixpkgs/commit/22619de3be4768d9d32c0ccac668b53822d5018f)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20383582899

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472516-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6d207d1ikrz5c5cv7nd4vl1j6jivl3js-python3.12-luma-core-2.5.3 \
  /nix/store/ig80kxkzp5vdp9xr0s93p6cbq0236sz2-python3.12-luma-core-2.5.3-dist \
  /nix/store/k5gwy96chkh64x2kj2bcisazp4bhqddd-python3.13-luma-core-2.5.3 \
  /nix/store/xazv5dy2j3w4knqv9d75w1n1alryvam7-python3.13-luma-core-2.5.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472516-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lkmpddharyc6wwmada31qymcmd9dy01l-python3.12-luma-core-2.5.3 \
  /nix/store/a85p483ibqwrlg41np9w47hjxmgdb9nk-python3.12-luma-core-2.5.3-dist \
  /nix/store/83xarzzkiqrk3kr3bvzxd6smabv0pcqn-python3.13-luma-core-2.5.3 \
  /nix/store/a81ajg3h97s2a6jxlx49g49crpv7nf0j-python3.13-luma-core-2.5.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.luma-core
- python312Packages.luma-core.dist
- python313Packages.luma-core
- python313Packages.luma-core.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.luma-core
- python312Packages.luma-core.dist
- python313Packages.luma-core
- python313Packages.luma-core.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
