From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dpcontracts: fix tests
Date: Tue, 07 Jul 2026 16:24:49 +0000
Message-ID: <539321.c4906004847@nixpkgs.nixlore.dev>
In-Reply-To: <539321@nixpkgs.nixlore.dev>
References: <539321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539321#issuecomment-4906004847
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539321`
Commit: [`89263e2a8c0f079f64323c25cef92e93c665cdb0`](https://github.com/NixOS/nixpkgs/commit/89263e2a8c0f079f64323c25cef92e93c665cdb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89263e2a8c0f079f64323c25cef92e93c665cdb0..pull/539321/head))
Merge: [`4f74f548010a7fee98142658f279aec7abba4a96`](https://github.com/NixOS/nixpkgs/commit/4f74f548010a7fee98142658f279aec7abba4a96)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28881557158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i4qs6g68r4w1m0v604jgp16x49kxrca7-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/gvf27apkzxjjksyq4wrfirc08m0azaaq-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/qq8j6b9bfzfd8ijnfwpyqg92iziap5wc-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/mia8bl74j4qalakadjlzn8azg16dij6s-python3.13-icontract-2.7.3 \
  /nix/store/454kpjh1dsmbcd0bcki5rd7q4gxcwlj2-python3.13-icontract-2.7.3-dist \
  /nix/store/b68jfnqkr2x2hvm4nanakgsd5jfipbb2-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/z906375n7ix46zpvki158zflirc24b7k-python3.13-pylddwrap-1.2.2 \
  /nix/store/rfxm5jqjkjvqkhlr9k1ci8w9ag9wwlsj-python3.13-pysfcgal-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l90k34sbzpf0g5r1wnkgf5z9p2whlsmv-python3.13-pysfcgal-2.2.0-dist \
  /nix/store/smpm1r04w8v52zmb2gmpdrikcw2yj04k-python3.13-icontract-2.7.3 \
  /nix/store/gln3gcpz97vlh2dirkiyxdjr8mqnndn1-python3.13-pysfcgal-2.2.0 \
  /nix/store/rpg1w8y31pch0hcq2lha85id9jmpr733-python3.13-icontract-2.7.3-dist \
  /nix/store/wx37gmyix60hjgzhpr9a0wdgnyv9akv9-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/rj1d5w49rz2kcg0238lpnylp2fnkl13y-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/61glvzqmgifrrg4xqrx1mxglq5gzkx8q-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/7kayhndrp0m16l82rv4ss71pbcq24r5k-python3.13-pylddwrap-1.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9012pn2zvrnpdgymm7mx9m0vpvkn20pz-python3.13-icontract-2.7.3 \
  /nix/store/kv8h2nmc07vmn47b6pc64isizpa774zs-python3.13-dpcontracts-0.6.0-unstable-2018-11-20 \
  /nix/store/f8yy5z2ifl09b2a47m50dhvb356m5a1d-python3.13-pysfcgal-2.2.0 \
  /nix/store/3m91n5rsm464qkqj1v34g0m1fxq3y324-python3.13-dpcontracts-0.6.0-unstable-2018-11-20-dist \
  /nix/store/197qkwgq17nm6n44272w0wjx9rpx7g3b-python3.13-icontract-2.7.3-dist \
  /nix/store/hpafidbk2rkmck9h7f9m14rfn064xw27-python3.13-pysfcgal-2.2.0-dist
```
---
### `x86_64-linux`
:x: 4 packages still failing to build (also failed on master):

- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal
:white_check_mark: 4 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal

---
### `aarch64-linux`
:x: 4 packages still failing to build (also failed on master):

- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal
:white_check_mark: 4 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages still failing to build (also failed on master):

- python314Packages.dpcontracts
- python314Packages.icontract
- python314Packages.pysfcgal
:white_check_mark: 3 packages built:

- python313Packages.dpcontracts
- python313Packages.icontract
- python313Packages.pysfcgal
