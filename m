From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 143.0.7499.109 -> 143.0.7499.146
Date: Wed, 17 Dec 2025 02:03:04 +0000
Message-ID: <471527.c3663303444@nixpkgs.nixlore.dev>
In-Reply-To: <471527@nixpkgs.nixlore.dev>
References: <471527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471527#issuecomment-3663303444
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471527`
Commit: [`ca2e46fcb965554e8f36ba3b49ed77b32ac5a853`](https://github.com/NixOS/nixpkgs/commit/ca2e46fcb965554e8f36ba3b49ed77b32ac5a853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca2e46fcb965554e8f36ba3b49ed77b32ac5a853..pull/471527/head))
Merge: [`0dbec43bd07b4b7abb105dab9f4d4777bac18e77`](https://github.com/NixOS/nixpkgs/commit/0dbec43bd07b4b7abb105dab9f4d4777bac18e77)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20288974452

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471527-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9kgrn8h9ii37c3xnlpj510j1z93vnnj9-google-chrome-143.0.7499.146 \
  /nix/store/hqwl02azg577lfk9vjqqgdvjhvwpzzca-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471527-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vdn4dwaz3a8dwjvrcl9bybwji8kvz5n2-google-chrome-143.0.7499.147 \
  /nix/store/hn4jw3x69cgvl08k149fg2a6rs2nw4wy-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471527-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/np29v990qwlibb8g3lrznyrjyri6xpcr-google-chrome-143.0.7499.147 \
  /nix/store/l2nrsdiyhx7gnfwkxv0smihkilgg5mrr-netflix-via-google-chrome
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
