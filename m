From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] intelephense: 1.14.4 -> 1.16.1
Date: Sat, 06 Dec 2025 21:12:58 +0000
Message-ID: <468527.c3621148918@nixpkgs.nixlore.dev>
In-Reply-To: <468527@nixpkgs.nixlore.dev>
References: <468527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468527#issuecomment-3621148918
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468527`
Commit: [`3534abf59b21e19c58a653883188f129c43cedfd`](https://github.com/NixOS/nixpkgs/commit/3534abf59b21e19c58a653883188f129c43cedfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3534abf59b21e19c58a653883188f129c43cedfd..pull/468527/head))
Merge: [`c99e7018c82466529feda861e36b96bcae450d48`](https://github.com/NixOS/nixpkgs/commit/c99e7018c82466529feda861e36b96bcae450d48)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19994256218

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468527-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1923arbz4xd5bn47i2n95nxp09jlkhlg-intelephense-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468527-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9izns8rj5hc2mqa170fmf16mkrlq3p8v-intelephense-1.16.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468527-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/58gslwfsyz1s5h6gy3p2d1xqc3wwqrgv-intelephense-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468527-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9f02figsqbvi53s0vhbnw0c1mxz8yj1f-intelephense-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intelephense

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intelephense
