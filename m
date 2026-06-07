From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scalib: make portable and add nix-update-script
Date: Sun, 07 Jun 2026 10:57:47 +0000
Message-ID: <529070.c4642283592@nixpkgs.nixlore.dev>
In-Reply-To: <529070@nixpkgs.nixlore.dev>
References: <529070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529070#issuecomment-4642283592
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529070`
Commit: [`2ec4a11a78abb311125854326ba3e8664fd7e75b`](https://github.com/NixOS/nixpkgs/commit/2ec4a11a78abb311125854326ba3e8664fd7e75b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ec4a11a78abb311125854326ba3e8664fd7e75b..pull/529070/head))
Merge: [`cb331d50bf47adcf043473414ad7d1c75b427d5f`](https://github.com/NixOS/nixpkgs/commit/cb331d50bf47adcf043473414ad7d1c75b427d5f)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27090269731

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xw8xlzv6nsf2kd61xghajjv4c7rdajwz-python3.13-scalib-0.6.4 \
  /nix/store/h7gsfkxi6liq5n1cpd6xwvhyk8ijfy70-python3.13-scalib-0.6.4-dist \
  /nix/store/jrfw7hzzd922wv6wr3yjv9wspkqm2j3p-python3.14-scalib-0.6.4 \
  /nix/store/lqqirjikjx8xgqvhcjy1qc23z7qmzi6j-python3.14-scalib-0.6.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zz737wm1lyfbbc9a8xkkkyvrbn39s2bk-python3.13-scalib-0.6.4 \
  /nix/store/b1lhb4c4i8z7k1zl0a1j2w9xnnw29b7c-python3.13-scalib-0.6.4-dist \
  /nix/store/hhzrjdsdmvifz11kg7hgidfdcfdnwpa6-python3.14-scalib-0.6.4 \
  /nix/store/v0mccv1vhzv6imbykp5wkagrg3sdz48b-python3.14-scalib-0.6.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gpm1hpln2dib4g6g7vbd888k8cicz9ma-python3.13-scalib-0.6.4 \
  /nix/store/my11v73bahqrni5wzgzjmfyffd794whi-python3.13-scalib-0.6.4-dist \
  /nix/store/b6w9nrhzkizxnly6k95wp3n6mywwngnq-python3.14-scalib-0.6.4 \
  /nix/store/9i3qfqk15injb3vvr9qzaszzimm631gd-python3.14-scalib-0.6.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4idnqgdb7bawbbf89yci3hk6nnk8vsxh-python3.13-scalib-0.6.4 \
  /nix/store/kagd87l28ggq99h6jmvkl65vara92zkq-python3.13-scalib-0.6.4-dist \
  /nix/store/x7lrl7rlh72ci13c9cjda6vwl04lkyml-python3.14-scalib-0.6.4 \
  /nix/store/rgrz7s47992kn26v46vaxh32i6p40qk9-python3.14-scalib-0.6.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.scalib
- python314Packages.scalib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.scalib
- python314Packages.scalib

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.scalib
- python314Packages.scalib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.scalib
- python314Packages.scalib
