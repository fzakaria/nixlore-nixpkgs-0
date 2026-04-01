From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 146.0.7680.164 -> 146.0.7680.177
Date: Wed, 01 Apr 2026 00:15:04 +0000
Message-ID: <505492.c4166529278@nixpkgs.nixlore.dev>
In-Reply-To: <505492@nixpkgs.nixlore.dev>
References: <505492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505492#issuecomment-4166529278
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505492`
Commit: [`3225690a5cc170cfc5c6ff3db0bc43bb952b307d`](https://github.com/NixOS/nixpkgs/commit/3225690a5cc170cfc5c6ff3db0bc43bb952b307d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3225690a5cc170cfc5c6ff3db0bc43bb952b307d..pull/505492/head))
Merge: [`69685eb9f65b0c976d3aa81896c2c782fc083fbd`](https://github.com/NixOS/nixpkgs/commit/69685eb9f65b0c976d3aa81896c2c782fc083fbd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23825324893

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505492-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cx42jzdspr25rgscd6lhp6hqs0x8pfc1-google-chrome-146.0.7680.177 \
  /nix/store/8vnixw3prd1n6mj7vczbiv4k6a4jz2hj-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505492-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8q6s6lp63nz0xyb577bb4zm4yqwq6ap0-google-chrome-146.0.7680.178 \
  /nix/store/ppf5v9f3rdrp9y56yxzb59grkx3m02c9-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505492-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y6yf1lmlnlhi2ax1x1f17yp1c6m1il9s-google-chrome-146.0.7680.178 \
  /nix/store/5dsx9n96gbp4ch2g8wzj6l4rh0gi1dcv-netflix-via-google-chrome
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
