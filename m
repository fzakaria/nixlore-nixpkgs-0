From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_{9,10,11}: use buildGo126Module
Date: Tue, 01 Sep 2026 21:09:10 +0000
Message-ID: <558842.c5500466633@nixpkgs.nixlore.dev>
In-Reply-To: <558842@nixpkgs.nixlore.dev>
References: <558842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558842#issuecomment-5500466633
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558842`
Commit: [`29ca010761c2eb07e6fb9f7e8f16494f7a575701`](https://github.com/NixOS/nixpkgs/commit/29ca010761c2eb07e6fb9f7e8f16494f7a575701) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ca010761c2eb07e6fb9f7e8f16494f7a575701..pull/558842/head))
Merge: [`d54faed76f3fa0043f0e447b2664ca22af6b59b2`](https://github.com/NixOS/nixpkgs/commit/d54faed76f3fa0043f0e447b2664ca22af6b59b2)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33556073067/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/synwzhgvfqc5s8hdk4r9y0wa8jfyy42j-nomad-1.10.5 \
  /nix/store/zcz6ccha1ix92vnc7x7qfryzqyva4y6h-nomad-1.9.7 \
  /nix/store/99aqh9a5c9yjxkiia5g0qz9ja33a6zpz-nomad-1.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/7a1dxnq5nx4m0z0fzvqjcad66imsbg24-nomad-1.10.5 \
  /nix/store/0anpkw2lfkp8q7495wq0xp2wwbf0y6na-nomad-1.9.7 \
  /nix/store/x3wyq30dc5ixnwkzlfw5kd1wcvzqy78l-nomad-1.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/an0qpd5jlacs0xzy5yd3r553nfcrkm0p-nomad-1.11.3 \
  /nix/store/9xyx6h9r41p061pkb1iayc7fqj7qqqlh-nomad-1.10.5 \
  /nix/store/02a0jjn88s2h7aib8gga0inyrd213qs9-nomad-1.9.7
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- nomad (nomad_1_11)
- nomad_1_10
- nomad_1_9

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- nomad (nomad_1_11)
- nomad_1_10
- nomad_1_9

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- nomad (nomad_1_11)
- nomad_1_10
- nomad_1_9
