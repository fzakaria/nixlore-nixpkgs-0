From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] cewl: regenerate lockfile
Date: Mon, 01 Dec 2025 22:44:04 +0000
Message-ID: <466900.c3599275682@nixpkgs.nixlore.dev>
In-Reply-To: <466900@nixpkgs.nixlore.dev>
References: <466900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466900#issuecomment-3599275682
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466900`
Commit: [`8cedd0acad0b84495ab442bbe3425c78a950656f`](https://github.com/NixOS/nixpkgs/commit/8cedd0acad0b84495ab442bbe3425c78a950656f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cedd0acad0b84495ab442bbe3425c78a950656f..pull/466900/head))
Merge: [`3ffa36d1b843c45f340f90d259022ed3b73d3329`](https://github.com/NixOS/nixpkgs/commit/3ffa36d1b843c45f340f90d259022ed3b73d3329)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19839795198

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466900-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i3iyh7q8gw9f8glaadqbw7k5zgv1mcw6-cewl-5.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466900-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dvhzydxj76cm5k0b2s82d12cylvgv6xa-cewl-5.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466900-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dc0icj75k6hjjs7gnassixvv5b2ab0n4-cewl-5.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466900-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rk60jw7lnxkip91aj9bg1jqmavn5s4l9-cewl-5.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cewl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cewl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cewl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cewl
