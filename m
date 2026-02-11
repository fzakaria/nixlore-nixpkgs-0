From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codipack: 3.0.0 -> 3.1.0
Date: Wed, 11 Feb 2026 23:58:37 +0000
Message-ID: <488597.c3887880588@nixpkgs.nixlore.dev>
In-Reply-To: <488597@nixpkgs.nixlore.dev>
References: <488597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488597#issuecomment-3887880588
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488597`
Commit: [`03b3fc0cf18bcf86f6f92a762410524f44c059f7`](https://github.com/NixOS/nixpkgs/commit/03b3fc0cf18bcf86f6f92a762410524f44c059f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03b3fc0cf18bcf86f6f92a762410524f44c059f7..pull/488597/head))
Merge: [`3cea3cdecbac1d77528416100c011e08cbcfa318`](https://github.com/NixOS/nixpkgs/commit/3cea3cdecbac1d77528416100c011e08cbcfa318)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21927775668

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488597-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h7n94hgwrbkgld578rjisi9zlgdagif8-codipack-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488597-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jkh3c6ij5dh5r89cvwy9swpk83j3lp68-codipack-3.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488597-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lk1gc617xq7vgvcx46qkbph95cfv5ajn-codipack-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488597-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b8rhv4n6awsin3yz7kn8f9srrjb6x2w0-codipack-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codipack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- codipack

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- codipack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- codipack
