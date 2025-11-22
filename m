From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelephense: 1.14.4 -> 1.16.1
Date: Sat, 22 Nov 2025 03:46:40 +0000
Message-ID: <463918.c3565504311@nixpkgs.nixlore.dev>
In-Reply-To: <463918@nixpkgs.nixlore.dev>
References: <463918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463918#issuecomment-3565504311
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463918`
Commit: [`ec81b8de7e5edf46024b5bb02f2e45336d533793`](https://github.com/NixOS/nixpkgs/commit/ec81b8de7e5edf46024b5bb02f2e45336d533793) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec81b8de7e5edf46024b5bb02f2e45336d533793..pull/463918/head))
Merge: [`5a1e53646ba7efd02fe94e40dbb657c138d82184`](https://github.com/NixOS/nixpkgs/commit/5a1e53646ba7efd02fe94e40dbb657c138d82184)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19589716142

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463918-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j1j8an7850jghl8w46rha1lik22fy1sx-intelephense-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463918-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6n0b908775y6q6hflm3yaxy7cp5phdwx-intelephense-1.16.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463918-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2dkg91jadhwrgf6p1j18syl8bhcs9ymn-intelephense-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463918-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dsbv0s3h3d2y5w88nybq8w24269v0ahp-intelephense-1.16.0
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
