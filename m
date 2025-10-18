From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.2.2 -> 0.2.12
Date: Sat, 18 Oct 2025 06:26:12 +0000
Message-ID: <453139.c3417880892@nixpkgs.nixlore.dev>
In-Reply-To: <453139@nixpkgs.nixlore.dev>
References: <453139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453139#issuecomment-3417880892
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453139`
Commit: [`3aade266ca88c9cbcbafeea5c7f3e08c1bee9c47`](https://github.com/NixOS/nixpkgs/commit/3aade266ca88c9cbcbafeea5c7f3e08c1bee9c47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3aade266ca88c9cbcbafeea5c7f3e08c1bee9c47..pull/453139/head))
Merge: [`9673240fa6a95502a1acce0605d204d5400e23ea`](https://github.com/NixOS/nixpkgs/commit/9673240fa6a95502a1acce0605d204d5400e23ea)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18611804418

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453139-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lyxfr7qz2xj3fg5g75i4fxvnahvpbq48-naja-0.2.12 \
  /nix/store/gcnll0i54ysyp4wfia1zdl2sfx6sfib5-naja-0.2.12-dev \
  /nix/store/4vwsazf2qlmb31s2b2s62644x9wa2nyq-naja-0.2.12-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453139-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nzrc22gfcmayl2v8xzfbl31j5g8ndxkw-naja-0.2.12 \
  /nix/store/wzyx1ij9anbss4adbswa544myqw52ib3-naja-0.2.12-dev \
  /nix/store/h10knjxw3rqyc96q4z2xdylmq86lpqap-naja-0.2.12-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453139-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3ypn18jx84lxphzibqm06acyryhgbib6-naja-0.2.12 \
  /nix/store/c7j6w7spfnlnklfvp4a61xrix93b8r5y-naja-0.2.12-dev \
  /nix/store/9j0512qjli8p7gc9xp0c87aqh9802rlc-naja-0.2.12-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453139-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wbqybklcf7q9ha88xb1m266fndwhksbb-naja-0.2.12 \
  /nix/store/sgjw2x8jgrvj2aw2wpxik6hr40xzy6vy-naja-0.2.12-dev \
  /nix/store/qmwxbm3l1idajs680z3ddca2nsrv9qvv-naja-0.2.12-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib
