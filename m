From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.vectcl: fix for GCC 15
Date: Sat, 28 Mar 2026 02:59:44 +0000
Message-ID: <503444.c4146467583@nixpkgs.nixlore.dev>
In-Reply-To: <503444@nixpkgs.nixlore.dev>
References: <503444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503444#issuecomment-4146467583
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503444`
Commit: [`8e5ab3a065c02a0cb8beca0aeb73c58d3ce0ebba`](https://github.com/NixOS/nixpkgs/commit/8e5ab3a065c02a0cb8beca0aeb73c58d3ce0ebba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e5ab3a065c02a0cb8beca0aeb73c58d3ce0ebba..pull/503444/head))
Merge: [`0f7d19ccb516c86c7f236cc19673a0165e385255`](https://github.com/NixOS/nixpkgs/commit/0f7d19ccb516c86c7f236cc19673a0165e385255)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23675864503

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503444-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yixz1hpzm2ji8ghsk0pkq7j0y2hlrxnb-tcl-opencl-0.8 \
  /nix/store/3fqi9ci4a7ng08c9gpx9spmr4mv3jgy4-vectcl-0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503444-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nclvfrdm2hs8dsiq9ifgxgf08lajxnhp-tcl-opencl-0.8 \
  /nix/store/f47pn85mf7a0ymd1ydqw8nsg1bndra27-vectcl-0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503444-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nqkzqz5qmw8hb10li2khfpjrba8clhzs-tcl-opencl-0.8 \
  /nix/store/k1fp9ayk5vbhnydmlbdha0fay0y59dc0-vectcl-0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503444-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8flmn8lmxcsfdk0qcgl7wzh9bi7173cy-tcl-opencl-0.8 \
  /nix/store/wxzwsmvy1hizxls5l6bkxd489nnjzh1z-vectcl-0.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tclPackages.tcl-opencl
- tclPackages.vectcl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tclPackages.tcl-opencl
- tclPackages.vectcl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tclPackages.tcl-opencl
- tclPackages.vectcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tclPackages.tcl-opencl
- tclPackages.vectcl
