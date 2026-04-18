From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] quadprogpp: set __structuredAttrs and strictDeps
Date: Sat, 18 Apr 2026 15:26:11 +0000
Message-ID: <511169.c4273997247@nixpkgs.nixlore.dev>
In-Reply-To: <511169@nixpkgs.nixlore.dev>
References: <511169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511169#issuecomment-4273997247
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511169`
Commit: [`ed69ea457f411856748b95bd84b321f88696398a`](https://github.com/NixOS/nixpkgs/commit/ed69ea457f411856748b95bd84b321f88696398a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed69ea457f411856748b95bd84b321f88696398a..pull/511169/head))
Merge: [`cc35fbf95856e4ab99a88b5fafec55ee6131f0cc`](https://github.com/NixOS/nixpkgs/commit/cc35fbf95856e4ab99a88b5fafec55ee6131f0cc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607696159

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511169-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yv48jz5055g90drvmdiijhqqnawj5vcf-hmatrix-quadprogpp-0.4.0.0 \
  /nix/store/7v6jh6abw168zgspc51qwnli72ayglv4-hmatrix-quadprogpp-0.4.0.0-doc \
  /nix/store/jwz5nygnkl5r0lp8nx0ms5yhzmb5sa4z-quadprogpp-1.2.2-unstable-2025-12-03
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511169-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lsns4vvm5lz3ls1cdadiwrlfk3mqa4c6-hmatrix-quadprogpp-0.4.0.0 \
  /nix/store/ijqrhr8jpijbxdnyjanfmgv6mlbg10jc-hmatrix-quadprogpp-0.4.0.0-doc \
  /nix/store/wbzvi71b69dzi6x1ax2g1yzzsbcjarw3-quadprogpp-1.2.2-unstable-2025-12-03
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511169-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/icksxrgwdr2bm989v37ngzsliqq9dw5p-hmatrix-quadprogpp-0.4.0.0 \
  /nix/store/h9c2523cxkkdi18n2anyhjl70098vwrb-hmatrix-quadprogpp-0.4.0.0-doc \
  /nix/store/n08dd8s4vm4c824z71dbsk966vdd6l6x-quadprogpp-1.2.2-unstable-2025-12-03
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511169-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xzphnyppj6q7cv3dycqkz426vs5j57gv-hmatrix-quadprogpp-0.4.0.0 \
  /nix/store/0krqvckpcp63dq75bpfh1fv3qc6ahw1c-hmatrix-quadprogpp-0.4.0.0-doc \
  /nix/store/n07yzz3g5fkzpjxxhd3qhp8vc6q5h0ls-quadprogpp-1.2.2-unstable-2025-12-03
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.hmatrix-quadprogpp
- haskellPackages.hmatrix-quadprogpp.doc
- quadprogpp

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- haskellPackages.hmatrix-quadprogpp
- haskellPackages.hmatrix-quadprogpp.doc
- quadprogpp

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- haskellPackages.hmatrix-quadprogpp
- haskellPackages.hmatrix-quadprogpp.doc
- quadprogpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- haskellPackages.hmatrix-quadprogpp
- haskellPackages.hmatrix-quadprogpp.doc
- quadprogpp
