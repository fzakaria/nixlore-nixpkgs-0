From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] mktoc: 4.0.0 -> 5.1.1
Date: Sun, 04 Jan 2026 20:15:54 +0000
Message-ID: <476909.c3708392026@nixpkgs.nixlore.dev>
In-Reply-To: <476909@nixpkgs.nixlore.dev>
References: <476909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476909#issuecomment-3708392026
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476909`
Commit: [`417c4a8f9a2331791b013f6b455f3b98188c9c8f`](https://github.com/NixOS/nixpkgs/commit/417c4a8f9a2331791b013f6b455f3b98188c9c8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/417c4a8f9a2331791b013f6b455f3b98188c9c8f..pull/476909/head))
Merge: [`7923f506174dcea5ad9607cb058605ce18c3a024`](https://github.com/NixOS/nixpkgs/commit/7923f506174dcea5ad9607cb058605ce18c3a024)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20698400173

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/09kcqjfg4zymjiv0d6cdmvfba5lp9icf-mktoc-5.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476909-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c14d323dvrmcljkkc6819ihnqagkwmmy-mktoc-5.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zg3r55nhb7mlxvjbilbrsfxwvgxwhsdv-mktoc-5.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/akzpmr4v99rcm88h7aq6ccwywccwyxrb-mktoc-5.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mktoc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mktoc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mktoc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mktoc
