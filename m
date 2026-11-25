From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] draupnir: 3.1.0 -> 3.2.0
Date: Wed, 25 Nov 2026 11:42:17 +0000
Message-ID: <592999.c7161390465@nixpkgs.nixlore.dev>
In-Reply-To: <592999@nixpkgs.nixlore.dev>
References: <592999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592999#issuecomment-7161390465
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592999 --tests`
Commit: [`8c5b2302a773a37df6f49c900b6211850ebdb411`](https://github.com/NixOS/nixpkgs/commit/8c5b2302a773a37df6f49c900b6211850ebdb411) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c5b2302a773a37df6f49c900b6211850ebdb411..pull/592999/head))
Merge: [`66d0f3d6d85b63d24b1a516983f6c4a31de6ea37`](https://github.com/NixOS/nixpkgs/commit/66d0f3d6d85b63d24b1a516983f6c4a31de6ea37)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45605131100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4q06l7xr656daqnh8q7na197ps5six89-vm-test-run-draupnir \
  /nix/store/faqr8r2crij86wnia25iaf4gwcmcbca9-draupnir-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/bkb1g5j52hb79bb4dqh0qrscwkm4g1aq-draupnir-3.2.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/sbn3p1za2b9b8jqc2z050kgd0apr3y7k-draupnir-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/bw1yn6k1rp055r3a4c8b4rpjlnr1sl4b-draupnir-3.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- draupnir.tests.draupnir
:white_check_mark: 1 package built:

- draupnir

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir
