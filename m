From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 144.0.7559.59 -> 144.0.7559.96
Date: Wed, 21 Jan 2026 00:24:31 +0000
Message-ID: <482130.c3775561233@nixpkgs.nixlore.dev>
In-Reply-To: <482130@nixpkgs.nixlore.dev>
References: <482130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482130#issuecomment-3775561233
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482130`
Commit: [`6ec69cec7429ea5e1d46bdbae6e65aa42a8c122a`](https://github.com/NixOS/nixpkgs/commit/6ec69cec7429ea5e1d46bdbae6e65aa42a8c122a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ec69cec7429ea5e1d46bdbae6e65aa42a8c122a..pull/482130/head))
Merge: [`45cd741dc62083ec14c48c4cc0e500085532d4a5`](https://github.com/NixOS/nixpkgs/commit/45cd741dc62083ec14c48c4cc0e500085532d4a5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21192269571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482130-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sl5jsqdv6w4x1cz9xhadpi06y6hyhd4j-google-chrome-144.0.7559.96 \
  /nix/store/r6p248rfiz5c68aarpd3np38219djy0l-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482130-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zzsihnx44inm14g3685xvczfhhgd3cpb-google-chrome-144.0.7559.97 \
  /nix/store/z1df29wnf63p85bf9gcdxnab0vafd1z1-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482130-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dpvd4bszacpr1c1dwq3nkg83cfj0yvk1-google-chrome-144.0.7559.97 \
  /nix/store/yrv703szgw04cnapgx2m4cih4v0my74f-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
