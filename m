From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] openresty: 1.31.8.1 -> 1.31.9.1
Date: Wed, 25 Nov 2026 01:52:17 +0000
Message-ID: <592752.c7150055172@nixpkgs.nixlore.dev>
In-Reply-To: <592752@nixpkgs.nixlore.dev>
References: <592752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592752#issuecomment-7150055172
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592752 --tests`
Commit: [`a19da2ecfa84d0d264b9ccec1e04f4cdc3aa10c9`](https://github.com/NixOS/nixpkgs/commit/a19da2ecfa84d0d264b9ccec1e04f4cdc3aa10c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a19da2ecfa84d0d264b9ccec1e04f4cdc3aa10c9..pull/592752/head))
Merge: [`37c97d7717531943dd7d1a1fc523a6c62d3004f1`](https://github.com/NixOS/nixpkgs/commit/37c97d7717531943dd7d1a1fc523a6c62d3004f1)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45526763323/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/v38drx8k10vy9r615l4y7z3hdk4k40f7-openresty-1.31.9.1-doc \
  /nix/store/x22lqxfrg6189g5nk3lrw9il7pa7rihm-vm-test-run-nginx-variant-openresty \
  /nix/store/3zy6gf2mb9n4ynwczj9xxijndw65w1kb-vm-test-run-openresty-lua \
  /nix/store/1d741r5ni6k7v458s4jkwd0j2qr1zbaz-openresty-1.31.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/syfh44zgv15vl87lxf15016jgw2nvvkh-openresty-1.31.9.1-doc \
  /nix/store/2sbshq4ds9mm5qp51rlw7sxczhcps6sk-openresty-1.31.9.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/x6nyz846h74zh87kpxqbw1wdwsqzy7a2-openresty-1.31.9.1-doc \
  /nix/store/wf8cnxb25jqcf42k4sxjx2qnvsgnjvz4-openresty-1.31.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/aqr6wk60lh4yc6xyx5j44b7ybsxd2nn0-openresty-1.31.9.1 \
  /nix/store/q3zykz9wh1f9vm1ygcj0jx0hwfbm1rza-openresty-1.31.9.1-doc
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- openresty.tests.openresty-lua
- openresty.tests.openresty
:white_check_mark: 1 package built:

- openresty

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- openresty
:grey_question: 2 packages not supported on this runner:

- openresty.tests.openresty
- openresty.tests.openresty-lua

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- openresty
:grey_question: 2 packages not supported on this runner:

- openresty.tests.openresty
- openresty.tests.openresty-lua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- openresty
:grey_question: 2 packages not supported on this runner:

- openresty.tests.openresty
- openresty.tests.openresty-lua
