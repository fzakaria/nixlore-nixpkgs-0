From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plopp: correct package hash
Date: Wed, 03 Jun 2026 23:55:59 +0000
Message-ID: <527686.c4617694018@nixpkgs.nixlore.dev>
In-Reply-To: <527686@nixpkgs.nixlore.dev>
References: <527686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527686#issuecomment-4617694018
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527686`
Commit: [`85cc6a6ad115608c593bd7955e239e296904b0f8`](https://github.com/NixOS/nixpkgs/commit/85cc6a6ad115608c593bd7955e239e296904b0f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85cc6a6ad115608c593bd7955e239e296904b0f8..pull/527686/head))
Merge: [`9e03f2ce297aa8f1d5874ae625f9f6ce482da4da`](https://github.com/NixOS/nixpkgs/commit/9e03f2ce297aa8f1d5874ae625f9f6ce482da4da)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/26920443285

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527686-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h4a5jbq9vy89hn97is88npxh17ymvf97-python3.13-plopp-26.5.0 \
  /nix/store/mvgaswhd61v2xk1ran0x45crz175vhd0-python3.13-plopp-26.5.0-dist \
  /nix/store/4k02h9lshcpm663a581y2x6c48gn39kf-python3.14-plopp-26.5.0 \
  /nix/store/yla5318b5zipcljl6ihh94ja76sl0jk6-python3.14-plopp-26.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527686-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nn34hwp69r1lm127sz0f8rbrj94lzhjx-python3.13-plopp-26.5.0 \
  /nix/store/rbl6wqr4bldhr51saz1yd8vw3k8fl74a-python3.13-plopp-26.5.0-dist \
  /nix/store/md1h197h1r9jwj9prgq8z22qiz7vg4rp-python3.14-plopp-26.5.0 \
  /nix/store/lmg9rrfz5hyni8mrb28651994vi9lkfb-python3.14-plopp-26.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527686-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x7zla8vmcmplvgvd1w6h2836zs5x31l4-python3.13-plopp-26.5.0 \
  /nix/store/71hg84pwqrwdiqg59m823v8kgsfpvdxb-python3.13-plopp-26.5.0-dist \
  /nix/store/kl3n71cvmjyqjy1a5c447qx09kyzlixn-python3.14-plopp-26.5.0 \
  /nix/store/ky29vfc0iq7w71w3bsqrx4jcapjy3di1-python3.14-plopp-26.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.plopp
- python314Packages.plopp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.plopp
- python314Packages.plopp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.plopp
- python314Packages.plopp
