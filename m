From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] htb-toolkit: 0-unstable-2025-03-15 -> 0-unstable-2025-08-12
Date: Fri, 26 Dec 2025 02:17:45 +0000
Message-ID: <467555.c3691937415@nixpkgs.nixlore.dev>
In-Reply-To: <467555@nixpkgs.nixlore.dev>
References: <467555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467555#issuecomment-3691937415
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467555`
Commit: [`08b709144c849232a40edaa7533effbfb61be8f1`](https://github.com/NixOS/nixpkgs/commit/08b709144c849232a40edaa7533effbfb61be8f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08b709144c849232a40edaa7533effbfb61be8f1..pull/467555/head))
Merge: [`7c252215a3958425f9547a0191678e2f6eb19f0e`](https://github.com/NixOS/nixpkgs/commit/7c252215a3958425f9547a0191678e2f6eb19f0e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20514235426

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467555-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a5l9qjbdj0irq9xm3ap940k5l0lfs7d6-htb-toolkit-0-unstable-2025-08-12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467555-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nrz24mamf3i1kga1wzspsx39sgjygp21-htb-toolkit-0-unstable-2025-08-12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467555-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ipy9qpmv7smjrlx586qav0pi2c60x61b-htb-toolkit-0-unstable-2025-08-12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467555-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/srirb6dv07q5nz89gbicsxfj3q95gwad-htb-toolkit-0-unstable-2025-08-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- htb-toolkit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- htb-toolkit

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- htb-toolkit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- htb-toolkit
