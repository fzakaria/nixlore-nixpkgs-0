From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayavi: 4.8.3 -> 4.9.0
Date: Fri, 23 Oct 2026 12:40:04 +0000
Message-ID: <551304.c6365086314@nixpkgs.nixlore.dev>
In-Reply-To: <551304@nixpkgs.nixlore.dev>
References: <551304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551304#issuecomment-6365086314
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551304`
Commit: [`08a4d4d71d18b933acdc676ab9693118451e69b8`](https://github.com/NixOS/nixpkgs/commit/08a4d4d71d18b933acdc676ab9693118451e69b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08a4d4d71d18b933acdc676ab9693118451e69b8..pull/551304/head))
Merge: [`5770e9449efbd2686f4cd926593e188c7c0b0a31`](https://github.com/NixOS/nixpkgs/commit/5770e9449efbd2686f4cd926593e188c7c0b0a31)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39954360938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgilgb7siiyx0wnhg9n8ah8zg2zfcqv8-python3.13-mayavi-4.9.0-dist \
  /nix/store/c1yydddz8nx8px00id8f34nhm1fcl2fg-python3.14-mayavi-4.9.0-dist \
  /nix/store/99x21j5bzm1fwr2r0x7j2yjmkcfqs3y5-python3.13-mayavi-4.9.0 \
  /nix/store/phcc54cnrg9xgyljbyx1rx778dh5bn0x-python3.14-mayavi-4.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5yxxbpxk5mj8nxl38mzn8aqlwx7whfvl-python3.14-mayavi-4.9.0 \
  /nix/store/1pp0h8shw8n8vz51gv3k5lk8ij6zjc7s-python3.13-mayavi-4.9.0-dist \
  /nix/store/yiknp4nmim5kh1wy1vrs2sqgn2gnm6qh-python3.14-mayavi-4.9.0-dist \
  /nix/store/zkdcc24mz6zdm5nag58zp7kfklvbhrbl-python3.13-mayavi-4.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sk6jm88qwg1p6w6x7vmjb05qqbmhphhl-python3.13-mayavi-4.9.0-dist \
  /nix/store/rzvp7b4yk252snja36f51vs2i2jrllmp-python3.14-mayavi-4.9.0-dist \
  /nix/store/jj2lmd9mxxiavvlrlsbk2kmza3zxh3md-python3.13-mayavi-4.9.0 \
  /nix/store/hxjicacngsf323kj24gswj3qp4xc090f-python3.14-mayavi-4.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.mayavi
- python314Packages.mayavi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.mayavi
- python314Packages.mayavi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mayavi
- python314Packages.mayavi
