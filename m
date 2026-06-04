From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: migrate to pkgs/by-name
Date: Thu, 04 Jun 2026 13:48:10 +0000
Message-ID: <526152.c4622744775@nixpkgs.nixlore.dev>
In-Reply-To: <526152@nixpkgs.nixlore.dev>
References: <526152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526152#issuecomment-4622744775
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#526152](https://github.com/NixOS/nixpkgs/pull/526152)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526152`
Commit: [`26d8119a24991687a9f06be10864aa629de0c1c2`](https://github.com/NixOS/nixpkgs/commit/26d8119a24991687a9f06be10864aa629de0c1c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26d8119a24991687a9f06be10864aa629de0c1c2..pull/526152/head))
Merge: [`98b009bf547a26088d84068ba30c50e20fed1254`](https://github.com/NixOS/nixpkgs/commit/98b009bf547a26088d84068ba30c50e20fed1254)

Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/26955604333

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526152-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/rgqxkh4w69z88f4kx3j57wkjnqa6mlzw-yabause-0.9.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526152-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/gk5rvfwcqdp0hdqzr1rhz3b4nfk8i0xj-yabause-0.9.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yabause

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yabause

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
