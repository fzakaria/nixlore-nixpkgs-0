From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] draupnir: 3.1.0 -> 3.2.0
Date: Wed, 25 Nov 2026 11:41:18 +0000
Message-ID: <593000.c7161369356@nixpkgs.nixlore.dev>
In-Reply-To: <593000@nixpkgs.nixlore.dev>
References: <593000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593000#issuecomment-7161369356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 593000 --tests`
Commit: [`53b34b512a4742af96848e485f7331e3c9a479c6`](https://github.com/NixOS/nixpkgs/commit/53b34b512a4742af96848e485f7331e3c9a479c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53b34b512a4742af96848e485f7331e3c9a479c6..pull/593000/head))
Merge: [`fb436b038fecf3c6897a52a41d0d1ae8859a063b`](https://github.com/NixOS/nixpkgs/commit/fb436b038fecf3c6897a52a41d0d1ae8859a063b)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45605203877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4l4n9h2l5x4vfmjcrih8f8rpkxib4256-vm-test-run-draupnir \
  /nix/store/nfpj0la197phizbzsjf8pvf78gz9z30b-draupnir-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jw3d8ai99pqwy65xisqbz7jnmdlgpb0h-draupnir-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hafc30xxm08hjzza5m87q73pv6ii0939-draupnir-3.2.0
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- draupnir
:grey_question: 1 package not supported on this runner:

- draupnir.tests.draupnir
