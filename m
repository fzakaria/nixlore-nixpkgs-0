From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 143.0.7499.109 -> 143.0.7499.146
Date: Tue, 16 Dec 2025 22:39:20 +0000
Message-ID: <471478.c3662733961@nixpkgs.nixlore.dev>
In-Reply-To: <471478@nixpkgs.nixlore.dev>
References: <471478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471478#issuecomment-3662733961
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471478`
Commit: [`60ff3e311ab8758c350b0bbf5c3ebb6d3363956b`](https://github.com/NixOS/nixpkgs/commit/60ff3e311ab8758c350b0bbf5c3ebb6d3363956b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60ff3e311ab8758c350b0bbf5c3ebb6d3363956b..pull/471478/head))
Merge: [`37edc8efe9d246e0a343977f7d546dfcc15abbd6`](https://github.com/NixOS/nixpkgs/commit/37edc8efe9d246e0a343977f7d546dfcc15abbd6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20284892423

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3qfmnxq784fgl4z04w8yxv1dxp5b8nyy-google-chrome-143.0.7499.146 \
  /nix/store/7k5c4apnkb6xarnfzkr10fh99xz11n3j-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471478-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rkj4vs91vh88rhzl9zab5mr2d4wcfvm6-google-chrome-143.0.7499.147 \
  /nix/store/6ns4bx24p2755bigkayljm2q7d0hxvgc-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zmqxns7bsziv8drkbq6n4q17p0mp4pn9-google-chrome-143.0.7499.147 \
  /nix/store/z199szf0mnwi2wn8mrgigw5qa91jim6r-netflix-via-google-chrome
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
