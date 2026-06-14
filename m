From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.2.3 -> 1.2.4
Date: Sun, 14 Jun 2026 10:25:44 +0000
Message-ID: <531553.c4701458922@nixpkgs.nixlore.dev>
In-Reply-To: <531553@nixpkgs.nixlore.dev>
References: <531553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531553#issuecomment-4701458922
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531553`
Commit: [`ec9aef8dcda498ae526e1a50f5f60d8a6c77ec47`](https://github.com/NixOS/nixpkgs/commit/ec9aef8dcda498ae526e1a50f5f60d8a6c77ec47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec9aef8dcda498ae526e1a50f5f60d8a6c77ec47..pull/531553/head))
Merge: [`8b87c94d53b1ed6aa4ad4afe82178dc2de626f3a`](https://github.com/NixOS/nixpkgs/commit/8b87c94d53b1ed6aa4ad4afe82178dc2de626f3a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495757802/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6a8vyz5mknrh9ldd306qbgnyyh02acvv-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/m97pjhaz4x6s8i2y4kdmc6vjypm6dkk1-octave-11.3.0-statistics-1.8.3 \
  /nix/store/zj71q4d5p8qh6iv5pw5fx3ccympgpmmw-octave-11.3.0-datatypes-1.2.4 \
  /nix/store/g33al658xpwpl847iz21nig2gzr2nazh-octave-11.3.0-financial-0.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/naq68mynqacch3c3bn1qdfl2w0prc6b8-octave-11.3.0-datatypes-1.2.4 \
  /nix/store/d9mq4g7r4af96pbfj7j2z1wn6af0y0fx-octave-11.3.0-financial-0.5.4 \
  /nix/store/9gmf1xbzkddj45a0i5rkjlfw645f9kqj-octave-11.3.0-statistics-1.8.3 \
  /nix/store/g2lsvnw8cdxcg196i4hddvvj2bp825cw-octave-11.3.0-ncarray-1.0.6
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n7iimd7crbngfq2ydnhl8ns8szsrpjr3-octave-11.3.0-statistics-1.8.3 \
  /nix/store/8mjckfp3zvlh01wdbxfwnnj7naa3w6zi-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/zxrynb4fi1j3rgph56dqf5scxmhmncpv-octave-11.3.0-financial-0.5.4 \
  /nix/store/sfc9y9jnd6ywg7vjpiw8w08c9zsc2hq8-octave-11.3.0-datatypes-1.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bw8srbm3drl40sz0p4cz022s6dabvfyk-octave-11.3.0-financial-0.5.4 \
  /nix/store/iqknh6g0fcfba2gr6461ph469iy1bbwb-octave-11.3.0-statistics-1.8.3 \
  /nix/store/hz454n6nhwhblilv0p5rxapf05gwwj25-octave-11.3.0-ncarray-1.0.6 \
  /nix/store/98yxnl62fk403w2whkd1qp98bq47ij97-octave-11.3.0-datatypes-1.2.4
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.statistics

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.statistics

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.statistics

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- octavePackages.datatypes
- octavePackages.financial
- octavePackages.ncarray
- octavePackages.statistics
