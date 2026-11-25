From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] openresty: 1.31.8.1 -> 1.31.9.1
Date: Wed, 25 Nov 2026 01:44:43 +0000
Message-ID: <592753.c7149905224@nixpkgs.nixlore.dev>
In-Reply-To: <592753@nixpkgs.nixlore.dev>
References: <592753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592753#issuecomment-7149905224
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 592753 --tests`
Commit: [`99166d29ea027ff6089eb3188327726c30bd24bb`](https://github.com/NixOS/nixpkgs/commit/99166d29ea027ff6089eb3188327726c30bd24bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99166d29ea027ff6089eb3188327726c30bd24bb..pull/592753/head))
Merge: [`791495a550a2e66213f6da1402dc28bb3ae0b302`](https://github.com/NixOS/nixpkgs/commit/791495a550a2e66213f6da1402dc28bb3ae0b302)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45526720501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ny3xvm55kh8yfmzi8lcmvz53r8kkgibx-openresty-1.31.9.1-doc \
  /nix/store/gsdncvi2l8f1mzl65rp47j86sissvrqj-vm-test-run-openresty-lua \
  /nix/store/fycpw1qjwka412iba1gg9s5h1zpfd3vd-vm-test-run-nginx-openresty \
  /nix/store/hjmha5kz8wknb0isyb07q59r66myp1hf-vm-test-run-nginx-http3-openresty \
  /nix/store/4pby14qckv9rxqmr7jak8sxgr13xz1dv-openresty-1.31.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/b5v2smm1qxpx6kjvs5l8cbddsm9q0pc4-openresty-1.31.9.1-doc \
  /nix/store/d8spwn829qa3n7ch7n6s3bq22zqjn4sv-openresty-1.31.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/2177gb1nhrcrywzm3pbz8qz0i352sgiz-openresty-1.31.9.1 \
  /nix/store/0z3rcm9qsi0g6jkbjlhvmcndwjvkv81q-openresty-1.31.9.1-doc
```
---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- openresty.tests.openresty-lua
- openresty.tests.http3
- openresty.tests.basic
:white_check_mark: 1 package built:

- openresty

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- openresty
:grey_question: 3 packages not supported on this runner:

- openresty.tests.openresty-lua
- openresty.tests.http3
- openresty.tests.basic

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- openresty
:grey_question: 3 packages not supported on this runner:

- openresty.tests.basic
- openresty.tests.http3
- openresty.tests.openresty-lua
