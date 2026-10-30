From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llama-index-readers-docling: 0.4.2 -> 0.5.0
Date: Fri, 30 Oct 2026 21:37:42 +0000
Message-ID: <559804.c6533989603@nixpkgs.nixlore.dev>
In-Reply-To: <559804@nixpkgs.nixlore.dev>
References: <559804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559804#issuecomment-6533989603
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 559804`
Commit: [`eebfee2201f3797f77ea372a57524ef81796fc7d`](https://github.com/NixOS/nixpkgs/commit/eebfee2201f3797f77ea372a57524ef81796fc7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eebfee2201f3797f77ea372a57524ef81796fc7d..pull/559804/head))
Merge: [`5ca5f0a70e1a8fe2610a835e79b9ad30eefc03f4`](https://github.com/NixOS/nixpkgs/commit/5ca5f0a70e1a8fe2610a835e79b9ad30eefc03f4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41117097180/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2941pv5r1a4mmbzsscw5lf8k82x1b5z-python3.13-llama-index-readers-docling-0.5.0-dist \
  /nix/store/dbahsl27k7r383kcsvjkwq0q3897n9j2-python3.13-llama-index-readers-docling-0.5.0 \
  /nix/store/pgv07rpmnmvm54pwvlpsqqcxf8ipqgl2-python3.14-llama-index-readers-docling-0.5.0-dist \
  /nix/store/lda1bjn74kdqz90b7dylvmbk3p5kxsyr-python3.14-llama-index-readers-docling-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlhi3vni28scpliimn5j149g08axny9d-python3.14-llama-index-readers-docling-0.5.0 \
  /nix/store/dvj139bsy507z507x4qk1dji6c5n5ij6-python3.13-llama-index-readers-docling-0.5.0-dist \
  /nix/store/ijdbbplc67valhs4jir4lf5y6hpbfw4r-python3.13-llama-index-readers-docling-0.5.0 \
  /nix/store/7pwbalkmk726gn2q400zp2wd4qgmk8b8-python3.14-llama-index-readers-docling-0.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling
