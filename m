From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 1.3.2 -> 1.3.3
Date: Sun, 08 Feb 2026 01:02:08 +0000
Message-ID: <487797.c3865871097@nixpkgs.nixlore.dev>
In-Reply-To: <487797@nixpkgs.nixlore.dev>
References: <487797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487797#issuecomment-3865871097
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487797`
Commit: [`0e7b707b3a629a9af756b05af16e5ad3af1fc03c`](https://github.com/NixOS/nixpkgs/commit/0e7b707b3a629a9af756b05af16e5ad3af1fc03c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e7b707b3a629a9af756b05af16e5ad3af1fc03c..pull/487797/head))
Merge: [`aecd6dd56ceae57d462c1a5f7bc2d22740758684`](https://github.com/NixOS/nixpkgs/commit/aecd6dd56ceae57d462c1a5f7bc2d22740758684)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21789497665

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487797-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/628z4v3qdf967bd9inlgc11rkjnqzs3d-ncspot-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487797-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kc37pwid6y91c89wjd37rgsm7dq00vlk-ncspot-1.3.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487797-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/97pscvpm093zr2hz64xwl190sm6kapbv-ncspot-1.3.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487797-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/523zjjpzmb6y5ampmkwsvlq88msm4n2r-ncspot-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ncspot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ncspot
