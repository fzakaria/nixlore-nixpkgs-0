From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.12.2 -> 1.13.2
Date: Sun, 08 Nov 2026 19:44:25 +0000
Message-ID: <585062.c6726215302@nixpkgs.nixlore.dev>
In-Reply-To: <585062@nixpkgs.nixlore.dev>
References: <585062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585062#issuecomment-6726215302
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585062 --tests`
Commit: [`1006bab34f6d1f19f61bd8219ef6b47d5b2f4ae5`](https://github.com/NixOS/nixpkgs/commit/1006bab34f6d1f19f61bd8219ef6b47d5b2f4ae5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1006bab34f6d1f19f61bd8219ef6b47d5b2f4ae5..pull/585062/head))
Merge: [`70f6569127828ed76854ee9e48c521a6139299bd`](https://github.com/NixOS/nixpkgs/commit/70f6569127828ed76854ee9e48c521a6139299bd)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42515418650/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/65z3468qjsy4vbz5mm9kxg31lynar4x0-influxdb-1.13.2 \
  /nix/store/yjpbiyyhm0ssylakpxycf6hybh6fnnz0-vm-test-run-influxdb
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/3vwf75v93nrpknl1wdhsv830645w4dw0-influxdb-1.13.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/qfppc9jzj58z78l7xh56cf0lhjmb8sds-influxdb-1.13.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- influxdb.tests.influxdb
:white_check_mark: 1 package built:

- influxdb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- influxdb
:grey_question: 1 package not supported on this runner:

- influxdb.tests.influxdb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- influxdb
:grey_question: 1 package not supported on this runner:

- influxdb.tests.influxdb
