From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algol68g: 3.12.0 -> 3.12.1
Date: Fri, 15 May 2026 05:49:28 +0000
Message-ID: <520323.c4457243537@nixpkgs.nixlore.dev>
In-Reply-To: <520323@nixpkgs.nixlore.dev>
References: <520323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520323#issuecomment-4457243537
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520323`
Commit: [`a0cf9a0d813e4127da57efa85e3fb0931593083e`](https://github.com/NixOS/nixpkgs/commit/a0cf9a0d813e4127da57efa85e3fb0931593083e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0cf9a0d813e4127da57efa85e3fb0931593083e..pull/520323/head))
Merge: [`107dd4304120c047a86a48c258657c557f5b3ea5`](https://github.com/NixOS/nixpkgs/commit/107dd4304120c047a86a48c258657c557f5b3ea5)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25902376857

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520323-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dqjbdjcaswj03sl46h0bpx1ab9hd6dp3-algol68g-3.12.1 \
  /nix/store/7akir20gbphliwvfs54w2nsrb505ckkr-algol68g-3.12.1-doc \
  /nix/store/c9ryfjkg40adhk20j5vkjkr2ipn5dz8z-algol68g-3.12.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520323-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mwxs4mafwjlrlpaacfp9p04mngc1csqv-algol68g-3.12.1 \
  /nix/store/8jngrb0s919sfvsfgkqgg066znvfpybq-algol68g-3.12.1-doc \
  /nix/store/1sw5m0l8vp32rpgfd36al3vx2xgmr6xg-algol68g-3.12.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520323-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ic9m58lp1zxy39923x265xwim2pab5m8-algol68g-3.12.1 \
  /nix/store/zaqf4sx36cp53ah2wq1mr0j6f36pnd0z-algol68g-3.12.1-doc \
  /nix/store/j5qfxcj7015ff19vavrxc6xfjfr3hyc2-algol68g-3.12.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520323-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/53sbybz97qac3xl9z1rkvn0vj3b8zwha-algol68g-3.12.1 \
  /nix/store/l1pxm1gihpjqi9d4apficw0mfw68vyvs-algol68g-3.12.1-doc \
  /nix/store/zk1kma1g3xb4sb0d8qr1wdzg9sh377ss-algol68g-3.12.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- algol68g
- algol68g.doc
- algol68g.man
