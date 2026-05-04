From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: fix build for qt6, update to unstable-2026-04-13, adopt
Date: Mon, 04 May 2026 23:36:45 +0000
Message-ID: <513383.c4375344009@nixpkgs.nixlore.dev>
In-Reply-To: <513383@nixpkgs.nixlore.dev>
References: <513383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513383#issuecomment-4375344009
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513383`
Commit: [`cf5ed7818331f0a19a9f546679b7c6f027e31475`](https://github.com/NixOS/nixpkgs/commit/cf5ed7818331f0a19a9f546679b7c6f027e31475) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf5ed7818331f0a19a9f546679b7c6f027e31475..pull/513383/head))
Merge: [`246e0ec05090e3bbc3ace3093f5a77d0c5fd018b`](https://github.com/NixOS/nixpkgs/commit/246e0ec05090e3bbc3ace3093f5a77d0c5fd018b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25349092899

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513383-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xq24hj5vh9cld5m3pphckr65yna1pxsl-fceux-2.6.6-unstable-2026-04-13 \
  /nix/store/25jki92bdf332jvvmc346j7ckjnapc3p-fceux-2.6.6-unstable-2026-04-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513383-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1nf5j4d2lcq81g7fkfn06rb378fqcimx-fceux-2.6.6-unstable-2026-04-13 \
  /nix/store/q1lww20kq5nl12phiik0jqflj6avl6gg-fceux-2.6.6-unstable-2026-04-13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fceux (fceux-qt5)
- fceux-qt6

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fceux (fceux-qt5)
- fceux-qt6

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
