From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 144.0.7559.59 -> 144.0.7559.96
Date: Tue, 20 Jan 2026 23:34:33 +0000
Message-ID: <482113.c3775442006@nixpkgs.nixlore.dev>
In-Reply-To: <482113@nixpkgs.nixlore.dev>
References: <482113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482113#issuecomment-3775442006
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482113`
Commit: [`a7d1994bf5d94a08a1c0e8bcbd289a6a6ef8a032`](https://github.com/NixOS/nixpkgs/commit/a7d1994bf5d94a08a1c0e8bcbd289a6a6ef8a032) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7d1994bf5d94a08a1c0e8bcbd289a6a6ef8a032..pull/482113/head))
Merge: [`3662b06acd6a6cd08252537be186a3ba4520b49b`](https://github.com/NixOS/nixpkgs/commit/3662b06acd6a6cd08252537be186a3ba4520b49b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21191150672

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482113-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m2hm27jplvfjqgn444ix8xgy70il1ngy-google-chrome-144.0.7559.96 \
  /nix/store/mpxrg3hny6vvfd17dwdk3rrifv125yy4-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482113-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2bzdly1mdnkxnfrqgb1zxbqm31yikwma-google-chrome-144.0.7559.97 \
  /nix/store/7hdys97ridn3chg7vxdid3yg2a04wyzb-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482113-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rkg21rds49f00rirhqs2gcrmhqgcs1zs-google-chrome-144.0.7559.97 \
  /nix/store/n81dbic136grl62597svxax8wwy5ddql-netflix-via-google-chrome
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
