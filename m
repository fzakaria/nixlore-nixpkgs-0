From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: 1.13.2 -> 1.14.0; avoid pre-releases in updateScript
Date: Mon, 10 Nov 2025 22:39:51 +0000
Message-ID: <456007.c3514198846@nixpkgs.nixlore.dev>
In-Reply-To: <456007@nixpkgs.nixlore.dev>
References: <456007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456007#issuecomment-3514198846
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#456007](https://github.com/NixOS/nixpkgs/pull/456007)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456007`
Commit: [`7e58498e4a915b24e37bc4fff655ca9c9610e601`](https://github.com/NixOS/nixpkgs/commit/7e58498e4a915b24e37bc4fff655ca9c9610e601) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e58498e4a915b24e37bc4fff655ca9c9610e601..pull/456007/head))
Merge: [`3cd6a44ab08c8cb96c81e991aaaf12da65d658fa`](https://github.com/NixOS/nixpkgs/commit/3cd6a44ab08c8cb96c81e991aaaf12da65d658fa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19248036651

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/czdqq24yybg037mfjqghbxawr59ncapm-avalanchego-1.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mklncgnhngm85rlq0dafzj2sj1r52li7-avalanchego-1.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456007-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/910n3pc55dgp6hbm0fg9srr4yrpsq82w-avalanchego-1.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456007-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/073bmzxcmmw12bvp13gjmbkkkl387gqs-avalanchego-1.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanchego
