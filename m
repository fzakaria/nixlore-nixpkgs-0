From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kopf: 1.45.1 -> 1.45.2
Date: Tue, 03 Nov 2026 06:16:45 +0000
Message-ID: <582259.c6596877116@nixpkgs.nixlore.dev>
In-Reply-To: <582259@nixpkgs.nixlore.dev>
References: <582259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582259#issuecomment-6596877116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582259`
Commit: [`c9477425abcc7f5b7c1f3c9163f7087ae4e56de8`](https://github.com/NixOS/nixpkgs/commit/c9477425abcc7f5b7c1f3c9163f7087ae4e56de8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9477425abcc7f5b7c1f3c9163f7087ae4e56de8..pull/582259/head))
Merge: [`8fc487dfd4c2674609ff091ac784f36add801906`](https://github.com/NixOS/nixpkgs/commit/8fc487dfd4c2674609ff091ac784f36add801906)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41587087356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0kdqi4f807pnb2k3s2w08pyx641533i-python3.13-kopf-1.45.2 \
  /nix/store/2bknpybx4972132hkfx6pq5sr96x4lav-python3.13-kopf-1.45.2-dist \
  /nix/store/7hnp0n7abyh58ifmmj9cxd0rislhfca6-python3.14-kopf-1.45.2-dist \
  /nix/store/h2falwj8kg4qsc19j8hw6mcn0k5bv9k1-python3.14-kopf-1.45.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4lmsf3yxrx5jrair8fwzdawf50cq2wj-python3.14-kopf-1.45.2 \
  /nix/store/ss46qay8ayjxby9mlzz7q0iq30gd54g1-python3.13-kopf-1.45.2 \
  /nix/store/kavlcc8wifh22hyycn20qxy4l7nnrccc-python3.13-kopf-1.45.2-dist \
  /nix/store/d2cncn1dpvmsl8zvf6wbmc2n4mq6m37i-python3.14-kopf-1.45.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.kopf
- python313Packages.kopf

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.kopf
- python313Packages.kopf

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.kopf
- python314Packages.kopf
