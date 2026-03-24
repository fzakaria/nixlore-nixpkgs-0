From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.disnake: fix build
Date: Tue, 24 Mar 2026 00:16:55 +0000
Message-ID: <502421.c4114543700@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421#issuecomment-4114543700
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502421`
Commit: [`07275af63d1271480138652bf5d2cd19b4699c1a`](https://github.com/NixOS/nixpkgs/commit/07275af63d1271480138652bf5d2cd19b4699c1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07275af63d1271480138652bf5d2cd19b4699c1a..pull/502421/head))
Merge: [`2c29a526bf0c8b60d47cb11dd201e80009acc6ae`](https://github.com/NixOS/nixpkgs/commit/2c29a526bf0c8b60d47cb11dd201e80009acc6ae)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23466530102

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502421-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ii2amhm01mfhy5fqamvnz37jwssvy01h-python3.13-disnake-2.11.0 \
  /nix/store/4yvlj3r40zf9pracg3a8jy8h5wsphfbz-python3.13-disnake-2.11.0-dist \
  /nix/store/c3k736nzb3iap0pskp0kqyvkwhsy9rkp-python3.14-disnake-2.11.0 \
  /nix/store/2kqz2iqlr0qpdsz1r77qdy80qgw8dfdg-python3.14-disnake-2.11.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502421-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/svfxj019y94lmyrpmpb41jq9c97qyq2y-python3.13-disnake-2.11.0 \
  /nix/store/r97a8mk650z2dy40s49qhnkxlvmgzvhl-python3.13-disnake-2.11.0-dist \
  /nix/store/8rg0y0m0cwlgg0fn1gwqf4l3dl11gf08-python3.14-disnake-2.11.0 \
  /nix/store/hlj7r0465qcbdq4hjgi64nv2wvpy2alh-python3.14-disnake-2.11.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist
