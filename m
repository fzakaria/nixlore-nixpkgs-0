From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] google-chrome: 145.0.7632.109/110 -> 145.0.7632.116/117
Date: Mon, 23 Feb 2026 22:23:49 +0000
Message-ID: <493467.c3947675854@nixpkgs.nixlore.dev>
In-Reply-To: <493467@nixpkgs.nixlore.dev>
References: <493467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493467#issuecomment-3947675854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493467`
Commit: [`450ab690f77fc533a2d6a096470cacd7cf447191`](https://github.com/NixOS/nixpkgs/commit/450ab690f77fc533a2d6a096470cacd7cf447191) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/450ab690f77fc533a2d6a096470cacd7cf447191..pull/493467/head))
Merge: [`1b3a804f5080654de20281e97b8533d04320f999`](https://github.com/NixOS/nixpkgs/commit/1b3a804f5080654de20281e97b8533d04320f999)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22327191596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493467-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nk011vvvygw3il9cs4xaavg3g6axvxw8-google-chrome-145.0.7632.116 \
  /nix/store/mh9xqfbli2llsivdnqmm0yn25k2kja49-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493467-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/98s90ak0acapxav18kwf8pvz1vmdivsp-google-chrome-145.0.7632.117 \
  /nix/store/ag6grj6l72lknkxjmg3iifx1r1mmlgsz-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493467-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s47jiwnjdrwfhp96f2lnl6nl6cwchl0y-google-chrome-145.0.7632.117 \
  /nix/store/4yn4yc55nwvpmraxyajsqf6fzgxpca8d-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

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
