From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin{,-web}: 10.11.7 -> 10.11.8
Date: Mon, 06 Apr 2026 04:23:37 +0000
Message-ID: <507129.c4190286959@nixpkgs.nixlore.dev>
In-Reply-To: <507129@nixpkgs.nixlore.dev>
References: <507129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507129#issuecomment-4190286959
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507129`
Commit: [`2cb104fae115fd2bb3976d9fc69bf23bd3c53555`](https://github.com/NixOS/nixpkgs/commit/2cb104fae115fd2bb3976d9fc69bf23bd3c53555) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cb104fae115fd2bb3976d9fc69bf23bd3c53555..pull/507129/head))
Merge: [`99c14fb911d212f6ce98a7144a38582bb444ca80`](https://github.com/NixOS/nixpkgs/commit/99c14fb911d212f6ce98a7144a38582bb444ca80)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24017467474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507129-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ag0ff5s9ba66645k1r5s36510jlp7g6w-jellyfin-web-10.11.8 \
  /nix/store/k9icldi2s2s01j45vmv0x67n4pq7avbk-jellyfin-10.11.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507129-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/nxa215dl7kk8ky7a5la26c2p089nwgys-jellyfin-10.11.8 \
  /nix/store/vq9xy8kxyrn38s6vm9gsk7kjivx9imf2-jellyfin-web-10.11.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507129-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/h36wl0g3f7mgaazjpf6k1i9mpnykiphl-jellyfin-web-10.11.8 \
  /nix/store/dfcsx6qwamcrk1pfi5p9lvnrmjpy9jjd-jellyfin-10.11.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507129-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yqnmf3152x8gwq46vn7g9kk3c3s0d8h1-jellyfin-10.11.8 \
  /nix/store/99nysw5w59wd2nq6969f8snwig54gcr9-jellyfin-web-10.11.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- jellyfin
- jellyfin-web

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jellyfin
- jellyfin-web

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jellyfin
- jellyfin-web

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- jellyfin
- jellyfin-web
