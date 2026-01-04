From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 4.16.1 -> 4.17.0
Date: Sun, 04 Jan 2026 16:41:10 +0000
Message-ID: <475578.c3708236182@nixpkgs.nixlore.dev>
In-Reply-To: <475578@nixpkgs.nixlore.dev>
References: <475578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475578#issuecomment-3708236182
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475578`
Commit: [`5f1d878ab7b91aa67f977d327a2e733ab0abd718`](https://github.com/NixOS/nixpkgs/commit/5f1d878ab7b91aa67f977d327a2e733ab0abd718) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f1d878ab7b91aa67f977d327a2e733ab0abd718..pull/475578/head))
Merge: [`ca5e6444eae77ab3dd04e6aa2b4d044da6d35664`](https://github.com/NixOS/nixpkgs/commit/ca5e6444eae77ab3dd04e6aa2b4d044da6d35664)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695884161

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475578-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/80vrfvc1kkd2rn96aqy0vszj6da1dgjy-git-cola-4.17.0 \
  /nix/store/m13jmdi82vfiksbfxfb7avlwyk4fq4bc-git-cola-4.17.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475578-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v85hx242gdac7yq398kwqsi1l7izg6by-git-cola-4.17.0 \
  /nix/store/p9xlamlks3vwq4jxpizg9c4cncyizvgh-git-cola-4.17.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475578-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fpv2g96xf3nx62hsr4a3rs25f21am8s1-git-cola-4.17.0 \
  /nix/store/c6m4fj1qdsfrf8zbas4ijma2qks52xa6-git-cola-4.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475578-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dqcma29jd950pvpg60cf7r97wn2x9vj4-git-cola-4.17.0 \
  /nix/store/pld5j5zd0sjvnmxh95cxb4db4k0lc0c4-git-cola-4.17.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist
