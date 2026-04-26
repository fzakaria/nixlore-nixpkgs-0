From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Sun, 26 Apr 2026 20:52:42 +0000
Message-ID: <513120.c4322977882@nixpkgs.nixlore.dev>
In-Reply-To: <513120@nixpkgs.nixlore.dev>
References: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120#issuecomment-4322977882
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513120`
Commit: [`05a51b5b48202c6de2c789c430bf5da56dbfce29`](https://github.com/NixOS/nixpkgs/commit/05a51b5b48202c6de2c789c430bf5da56dbfce29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05a51b5b48202c6de2c789c430bf5da56dbfce29..pull/513120/head))
Merge: [`3163c8c1c942fa2a90423ef3bfd58ab50aeecaa8`](https://github.com/NixOS/nixpkgs/commit/3163c8c1c942fa2a90423ef3bfd58ab50aeecaa8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966089375

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513120-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q7d60x0qp48sdnkd5q8y1r6dk4q78vxl-chef-cli-6.1.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513120-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sh7f9vy1kyrllpax6zpnhv1svjrz6c13-chef-cli-6.1.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513120-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w9p07xmmfs8ickjx4c4jrmqiq3my6n5l-chef-cli-6.1.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513120-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/452kgy9dl74bjrzm7b95d62kdn8rsrvj-chef-cli-6.1.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chef-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chef-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chef-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chef-cli
