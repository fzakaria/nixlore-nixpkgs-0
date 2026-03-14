From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nh: 4.2.0 -> 4.3.0
Date: Sat, 14 Mar 2026 00:42:51 +0000
Message-ID: <499714.c4058957635@nixpkgs.nixlore.dev>
In-Reply-To: <499714@nixpkgs.nixlore.dev>
References: <499714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499714#issuecomment-4058957635
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499714`
Commit: [`01eb19e4276818352830ef59f1e678e5e8bb89b7`](https://github.com/NixOS/nixpkgs/commit/01eb19e4276818352830ef59f1e678e5e8bb89b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01eb19e4276818352830ef59f1e678e5e8bb89b7..pull/499714/head))
Merge: [`8e35a14180c0270acb82ab22d7aa8d3d6c49fcc6`](https://github.com/NixOS/nixpkgs/commit/8e35a14180c0270acb82ab22d7aa8d3d6c49fcc6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23075920359

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499714-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8k11zr7lilrh7f5sdmpidbjw072pszvc-nh-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499714-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xf0i812bv2sms3xdazv8drlql79bwz0f-nh-4.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499714-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8j07bls3q700p2gz7krm1hrd2i7g4rvb-nh-4.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499714-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p1kqi7calk9bvf7gg1hprrcz10sjnihg-nh-4.3.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh
