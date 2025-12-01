From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] cewl: regenerate lockfile
Date: Mon, 01 Dec 2025 23:36:13 +0000
Message-ID: <466974.c3599437676@nixpkgs.nixlore.dev>
In-Reply-To: <466974@nixpkgs.nixlore.dev>
References: <466974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466974#issuecomment-3599437676
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466974`
Commit: [`76d2b5b18a77871316344e5d6a95e19ba5040560`](https://github.com/NixOS/nixpkgs/commit/76d2b5b18a77871316344e5d6a95e19ba5040560) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76d2b5b18a77871316344e5d6a95e19ba5040560..pull/466974/head))
Merge: [`c69be56b7656febb8342e4ce3693f58becc4d181`](https://github.com/NixOS/nixpkgs/commit/c69be56b7656febb8342e4ce3693f58becc4d181)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19841023490

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/al6v8dc37d7mlxpvvphd3r5kpg02iwma-cewl-5.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466974-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kcmvkq4ad1m4syni9a49l6f2pahmjwgm-cewl-5.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466974-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xss6543b9hay8h22966mrgkq285lwxn9-cewl-5.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466974-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8c2hxpc6rh84n1ynfpvwfs1nw2i8b7xv-cewl-5.5.2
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
