From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] nps: 0.2.9 -> 0.2.12; add mdaniels5757 as co-maintainer; set updateScript
Date: Wed, 10 Dec 2025 00:41:35 +0000
Message-ID: <469328.c3634875156@nixpkgs.nixlore.dev>
In-Reply-To: <469328@nixpkgs.nixlore.dev>
References: <469328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469328#issuecomment-3634875156
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469328`
Commit: [`5770084e5c9e082d11287a0adec4c82a55c583ba`](https://github.com/NixOS/nixpkgs/commit/5770084e5c9e082d11287a0adec4c82a55c583ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5770084e5c9e082d11287a0adec4c82a55c583ba..pull/469328/head))
Merge: [`b034f3419aa0e78b3d3b5e023d7fb143b7de27d7`](https://github.com/NixOS/nixpkgs/commit/b034f3419aa0e78b3d3b5e023d7fb143b7de27d7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20083020183

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469328-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wwns2hdxcmvniqgqqlwkny4mcfvy9xxg-nps-0.2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469328-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0yrr3qr92cbhzg84rwqrdgzprwgrl218-nps-0.2.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469328-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/af1bmx2q5a0r3gvs78gwz4xs57346d32-nps-0.2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469328-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ih19zs2qzc8334qb47l3gz423gl8rw68-nps-0.2.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nps

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nps
