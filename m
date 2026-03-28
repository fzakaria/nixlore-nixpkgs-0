From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] mafft: fix build with gcc15
Date: Sat, 28 Mar 2026 03:00:02 +0000
Message-ID: <503851.c4146468035@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851#issuecomment-4146468035
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503851`
Commit: [`a398d552d2ab318ef91ea7ba27a11d83e1f44416`](https://github.com/NixOS/nixpkgs/commit/a398d552d2ab318ef91ea7ba27a11d83e1f44416) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a398d552d2ab318ef91ea7ba27a11d83e1f44416..pull/503851/head))
Merge: [`c9b507974123563f21135bd6f4da4e157622a9a4`](https://github.com/NixOS/nixpkgs/commit/c9b507974123563f21135bd6f4da4e157622a9a4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23675899873

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503851-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dhwii9lfj1sc324r51q79kar5xcsj0a1-mafft-7.526 \
  /nix/store/ncmnvmwb54ha2s6sdynlxxpg19chrydx-phylophlan-3.1.1 \
  /nix/store/s5xnhyb8m77c816jqrf6ck7r0p6mv7i6-phylophlan-3.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503851-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n3ya3qpdylwsz22m2zri6c7328i6ib1c-mafft-7.526
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503851-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/576bsvjd1p2i8zxy4q6a5rnzy3zxfg08-mafft-7.526
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503851-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ddfjnzd6vfiv898x898yx1prb7w52brr-mafft-7.526
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mafft
- phylophlan
- phylophlan.dist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mafft

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mafft

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mafft
