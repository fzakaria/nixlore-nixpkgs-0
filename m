From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.drms: 0.9.0 -> 0.9.1
Date: Sun, 14 Jun 2026 13:19:58 +0000
Message-ID: <531649.c4701873540@nixpkgs.nixlore.dev>
In-Reply-To: <531649@nixpkgs.nixlore.dev>
References: <531649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531649#issuecomment-4701873540
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531649`
Commit: [`baf30af407d7260273affce46424918a41f52a17`](https://github.com/NixOS/nixpkgs/commit/baf30af407d7260273affce46424918a41f52a17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baf30af407d7260273affce46424918a41f52a17..pull/531649/head))
Merge: [`219c8e634b01565d872910f424559735908377b9`](https://github.com/NixOS/nixpkgs/commit/219c8e634b01565d872910f424559735908377b9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27499929205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g5hnyd9zzc8cvri8hnnkqpd0jys388v8-python3.14-sunpy-7.1.0 \
  /nix/store/y32a8nnyanbdl05lf7yi1g13h5a5zyzq-python3.14-drms-0.9.1-dist \
  /nix/store/8sa9z6wqzr7x937pydgfy192xd4hr83j-python3.13-drms-0.9.1-dist \
  /nix/store/qm6yrhgs4ayicz2549ynj4m93qarryan-python3.14-sunpy-7.1.0-dist \
  /nix/store/bfqwvy0nbv1vyw2gj0b5w3c7i3ggmkvh-python3.14-drms-0.9.1 \
  /nix/store/gc2bhvmzc4q0yj8rr95sv6zrpa7spddf-python3.13-drms-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xaypy05lkvp32w21nwwvr0gh2gdqywaq-python3.13-drms-0.9.1 \
  /nix/store/gkllxxp1dxbxcgdqag1qh2acmygp5zmm-python3.14-sunpy-7.1.0-dist \
  /nix/store/10g1zxg9hx1dkq8a0zpa57zi0if1lkf0-python3.14-drms-0.9.1 \
  /nix/store/dlzmhysfch80v53wa4ja6gzdqxblx551-python3.14-drms-0.9.1-dist \
  /nix/store/yshkvvnrb30hy0mv8njjqz41claj8b08-python3.14-sunpy-7.1.0 \
  /nix/store/18qkbfb9adxmsxq5savckmy9kzmkj1l5-python3.13-drms-0.9.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hwkpjnhm3ingm0iyf3p1009ianpaaw0q-python3.14-drms-0.9.1-dist \
  /nix/store/w7zgrzxb10ipf3g3jnfdl7yaj586h0pk-python3.13-drms-0.9.1 \
  /nix/store/g7wj2cbnhxc1wiix5if5dyh92k53lhw6-python3.14-drms-0.9.1 \
  /nix/store/qmc8pvi9inq2hxs2b4lva9fbl4fc4ddf-python3.13-drms-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hqqnspmsxpa3icqx6lk1z0jlag0vl50j-python3.14-drms-0.9.1 \
  /nix/store/50nm73w3cfnl5mjss5whmmv7nm872vl6-python3.13-drms-0.9.1-dist \
  /nix/store/jm7chikrsmzrvyscbkfzi2ly7ldqvc5k-python3.14-sunpy-7.1.0 \
  /nix/store/kcfvpqjws1w34f14vzq7av9gjr9ygrny-python3.14-drms-0.9.1-dist \
  /nix/store/3ackvy7fnysp41kjcsqjz72hp8r94amb-python3.13-drms-0.9.1 \
  /nix/store/3jaxkf2j86b4p4rabf49qa51dbw00v1d-python3.14-sunpy-7.1.0-dist
```
---
### `x86_64-linux`
:x: 1 package still failing to build (also failed on master):

- python313Packages.sunpy
:white_check_mark: 3 packages built:

- python313Packages.drms
- python314Packages.drms
- python314Packages.sunpy

---
### `aarch64-linux`
:x: 1 package still failing to build (also failed on master):

- python313Packages.sunpy
:white_check_mark: 3 packages built:

- python313Packages.drms
- python314Packages.drms
- python314Packages.sunpy

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.drms
- python314Packages.drms

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- python313Packages.sunpy
:white_check_mark: 3 packages built:

- python313Packages.drms
- python314Packages.drms
- python314Packages.sunpy
