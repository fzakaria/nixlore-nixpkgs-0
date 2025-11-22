From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cewl: regenerate lockfile
Date: Sat, 22 Nov 2025 04:06:27 +0000
Message-ID: <463920.c3565539933@nixpkgs.nixlore.dev>
In-Reply-To: <463920@nixpkgs.nixlore.dev>
References: <463920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463920#issuecomment-3565539933
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463920`
Commit: [`7968ed466d96899746cf4b2f45a43cace9a49b93`](https://github.com/NixOS/nixpkgs/commit/7968ed466d96899746cf4b2f45a43cace9a49b93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7968ed466d96899746cf4b2f45a43cace9a49b93..pull/463920/head))
Merge: [`96d4dff2b185c021a289a18bab87c1658ed9a927`](https://github.com/NixOS/nixpkgs/commit/96d4dff2b185c021a289a18bab87c1658ed9a927)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19589973364

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463920-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/69bxqdv17xbz2d0xpwvvcp97b152y479-cewl-5.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463920-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fy5fjazds9j0hpi2jj99b8zaia5d9sr6-cewl-5.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463920-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rx95ixhhyah069p647rg0386sg6ir874-cewl-5.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463920-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/199v5xqbwrws116gyad6m56wqjlp9mdf-cewl-5.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cewl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cewl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cewl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cewl
