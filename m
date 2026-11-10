From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: 2.111.0 -> 3.1.0
Date: Tue, 10 Nov 2026 22:12:49 +0000
Message-ID: <586419.c6780692046@nixpkgs.nixlore.dev>
In-Reply-To: <586419@nixpkgs.nixlore.dev>
References: <586419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586419#issuecomment-6780692046
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586419`
Commit: [`ade6d6f1ab1b1130d0c01424f0c8a4c94d3f926e`](https://github.com/NixOS/nixpkgs/commit/ade6d6f1ab1b1130d0c01424f0c8a4c94d3f926e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ade6d6f1ab1b1130d0c01424f0c8a4c94d3f926e..pull/586419/head))
Merge: [`cbcd3c9212d712e6f82eae260701b866eac90797`](https://github.com/NixOS/nixpkgs/commit/cbcd3c9212d712e6f82eae260701b866eac90797)

Triggered by @vidhanio (41439633)
Logs: https://github.com/vidhanio/nixpkgs-review-gha/actions/runs/42910991311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/9am98ff5k7yzggjxby03yyfyjni1m41m-supabase-cli-3.1.0 \
  /nix/store/gn1k4073ix5kcrj263yfzdby12lfgnr1-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/vn5dk1irhzjcxxvwn647n3gl12pkr6bn-supabase-cli-3.1.0 \
  /nix/store/j83xk96fdnglxp68vn4m5ixkz7w0dj0r-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/zg96qca7yvqmxz01cs63jj4jljzh4mp5-nixpkgs-manual-26.11 \
  /nix/store/sa0j33pjpyba8bwl0hpsahn77h3almxy-supabase-cli-3.1.0
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- supabase-cli

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- supabase-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- supabase-cli
