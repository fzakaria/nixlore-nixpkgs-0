From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beets-alternatives: 0.14.0 -> 0.14.1
Date: Wed, 13 May 2026 21:55:31 +0000
Message-ID: <509360.c4445505269@nixpkgs.nixlore.dev>
In-Reply-To: <509360@nixpkgs.nixlore.dev>
References: <509360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509360#issuecomment-4445505269
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509360`
Commit: [`a8244813090f0b095209dba50956a4116ce869dd`](https://github.com/NixOS/nixpkgs/commit/a8244813090f0b095209dba50956a4116ce869dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8244813090f0b095209dba50956a4116ce869dd..pull/509360/head))
Merge: [`e78f3dcdf94e9652dbea128c983c46f79500a9ee`](https://github.com/NixOS/nixpkgs/commit/e78f3dcdf94e9652dbea128c983c46f79500a9ee)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25828202929

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/crb5mj6aj3in54md2k2np5i0x6b4zgmd-python3.13-beets-alternatives-0.14.1 \
  /nix/store/76jsxkrmz6fh566za9lr7hgpgbfkj96m-python3.13-beets-alternatives-0.14.1-dist \
  /nix/store/kdx9a4q3l5nh159sxf7f8gb3n65zm250-python3.14-beets-alternatives-0.14.1 \
  /nix/store/2lk8zdc42ja52wxwac6v4ia8h2xpwybi-python3.14-beets-alternatives-0.14.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4qrij61h9r4vhl6zzhclrs80f29rmr1j-python3.13-beets-alternatives-0.14.1 \
  /nix/store/ia3zglsd46xfdhna6qbsap248vx6gi9b-python3.13-beets-alternatives-0.14.1-dist \
  /nix/store/jwc31nn6fjga8f9mcc7gbmbn9hv2aa6g-python3.14-beets-alternatives-0.14.1 \
  /nix/store/p3irh5vhaqp91sgpdz1c1hdnp8244j4x-python3.14-beets-alternatives-0.14.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509360-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wa2cjsigxr1j38rw3kr7mf0rkgggfn18-python3.13-beets-alternatives-0.14.1 \
  /nix/store/646fj1z5q0yb9csh5j9qf3p4gshfphhr-python3.13-beets-alternatives-0.14.1-dist \
  /nix/store/y604kbpl01l31pps3bz8qm2immm55rhw-python3.14-beets-alternatives-0.14.1 \
  /nix/store/7adnma4j0iqykk7764isy0cyqbfgjcsh-python3.14-beets-alternatives-0.14.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509360-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xnjww26sk18rhfs2pwfc8nn75sd18sry-python3.13-beets-alternatives-0.14.1 \
  /nix/store/g2pqma94n9s3zf34h2znb2lv8xhrwzsq-python3.13-beets-alternatives-0.14.1-dist \
  /nix/store/i80j30nl7wfi4kyd0585dzcwpfz61ny8-python3.14-beets-alternatives-0.14.1 \
  /nix/store/rma77kac4a0djlnw6c66y04c2s4wzpzj-python3.14-beets-alternatives-0.14.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python314Packages.beets-alternatives
- python314Packages.beets-alternatives.dist
