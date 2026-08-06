From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tencentcloud-sdk-python: 3.1.150 -> 3.1.151
Date: Thu, 06 Aug 2026 10:09:22 +0000
Message-ID: <549798.c5203230535@nixpkgs.nixlore.dev>
In-Reply-To: <549798@nixpkgs.nixlore.dev>
References: <549798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549798#issuecomment-5203230535
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549798`
Commit: [`1c11098689d91dea7fe2fbbab4df82f8ce67e454`](https://github.com/NixOS/nixpkgs/commit/1c11098689d91dea7fe2fbbab4df82f8ce67e454) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c11098689d91dea7fe2fbbab4df82f8ce67e454..pull/549798/head))
Merge: [`9cd79cab46d0e249e9a32e7f742e90d16408046f`](https://github.com/NixOS/nixpkgs/commit/9cd79cab46d0e249e9a32e7f742e90d16408046f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31091443692/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wqvsss3ax8b1y0asiqx9mv0vs97gasqb-python3.14-tencentcloud-sdk-python-3.1.151 \
  /nix/store/1c3cdnkm14q623gv5lwwbc90si0cm5sa-python3.13-tencentcloud-sdk-python-3.1.151 \
  /nix/store/afhfx5ijijsp32axw1nmiqjfcdy9f2l4-python3.14-tencentcloud-sdk-python-3.1.151-dist \
  /nix/store/l8vingmbarssnf1rylxjjrx4ssa258ll-python3.13-tencentcloud-sdk-python-3.1.151-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jlrm1vhmlbh66vcn5pbdlazvv9yhri01-python3.14-tencentcloud-sdk-python-3.1.151-dist \
  /nix/store/ss2fld9hdmnprwzshikf7jl31gszchh1-python3.13-tencentcloud-sdk-python-3.1.151-dist \
  /nix/store/q9c3bclspda4bq2s46s94vz5hzmzy9hx-python3.14-tencentcloud-sdk-python-3.1.151 \
  /nix/store/6axxcdwcd983mb56in1j49qh4w6gdbqv-python3.13-tencentcloud-sdk-python-3.1.151
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m19h84h5xjjg6cmwflzp8lv31831b5cj-python3.14-tencentcloud-sdk-python-3.1.151-dist \
  /nix/store/06z8412gc6vsmg7m6g2f1mgzgw53yibv-python3.13-tencentcloud-sdk-python-3.1.151-dist \
  /nix/store/v2ns44hss31q7gmzhz0cg6rj4lfpjmsh-python3.13-tencentcloud-sdk-python-3.1.151 \
  /nix/store/pzaf70i79lp2bwi8in682jxspqr3k4ng-python3.14-tencentcloud-sdk-python-3.1.151
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.tencentcloud-sdk-python
- python314Packages.tencentcloud-sdk-python
