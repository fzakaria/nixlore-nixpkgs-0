From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] matrix-conduit: 0.10.14 -> 0.10.16
Date: Thu, 12 Nov 2026 12:34:25 +0000
Message-ID: <587158.c6823739473@nixpkgs.nixlore.dev>
In-Reply-To: <587158@nixpkgs.nixlore.dev>
References: <587158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587158#issuecomment-6823739473
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 587158 --tests`
Commit: [`c725ea10b4e5552bafdd857791e0b02acbd1e283`](https://github.com/NixOS/nixpkgs/commit/c725ea10b4e5552bafdd857791e0b02acbd1e283) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c725ea10b4e5552bafdd857791e0b02acbd1e283..pull/587158/head))
Merge: [`8e56b653d14d019cf481b787e9f943271b5d64b8`](https://github.com/NixOS/nixpkgs/commit/8e56b653d14d019cf481b787e9f943271b5d64b8)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43214244594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/j0619dh91bhgm8j4pgd88c8a6adh5xfx-vm-test-run-matrix-conduit \
  /nix/store/zyqqn0jcl5k15jzbpz8mgbmr6bl7yy8q-matrix-conduit-0.10.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6fxl8fnvybyh5kdj8cymjrpjz9xdhaqn-matrix-conduit-0.10.16
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/xpvpivdp5f6nx8hvcxd058k0xgmmi8h2-matrix-conduit-0.10.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/1cs1c3l775dlpn3my4p4qpxbnb2cq2pf-matrix-conduit-0.10.16
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- matrix-conduit.tests.matrix-conduit
:white_check_mark: 1 package built:

- matrix-conduit

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- matrix-conduit
:grey_question: 1 package not supported on this runner:

- matrix-conduit.tests.matrix-conduit

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matrix-conduit
:grey_question: 1 package not supported on this runner:

- matrix-conduit.tests.matrix-conduit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matrix-conduit
:grey_question: 1 package not supported on this runner:

- matrix-conduit.tests.matrix-conduit
