From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: drop, rustdesk-flutter: rename to rustdesk, libsciter: drop
Date: Tue, 27 Oct 2026 23:22:09 +0000
Message-ID: <579827.c6456040087@nixpkgs.nixlore.dev>
In-Reply-To: <579827@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827#issuecomment-6456040087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579827`
Commit: [`894798cd90f3dfea3108aacc65dd2c8f0ad579ea`](https://github.com/NixOS/nixpkgs/commit/894798cd90f3dfea3108aacc65dd2c8f0ad579ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/894798cd90f3dfea3108aacc65dd2c8f0ad579ea..pull/579827/head))
Merge: [`446bf67b9421a05fc15479db87a8afa274cec010`](https://github.com/NixOS/nixpkgs/commit/446bf67b9421a05fc15479db87a8afa274cec010)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40599181729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wzwpjcys7r0vs7m75f2pba1l1lryapp-rustdesk-1.5.0 \
  /nix/store/66zy8a7icgl400j1zr210vxpfbz6g5nv-rustdesk-1.5.0-pubcache \
  /nix/store/i90709f15alm7ka86q45mxxc11i8gy1z-rustdesk-1.5.0-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zv4xdvrvniqfy7ic6y4k8hgrv9x4ix6h-rustdesk-1.5.0 \
  /nix/store/1rkj1g7z1famghmib3k4iii2pyjr8b7l-rustdesk-1.5.0-debug \
  /nix/store/0xa67a5y7v7xc5qzg94kaxil9y8834i9-rustdesk-1.5.0-pubcache
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- libsciter
- rustdesk-flutter

  :white_check_mark: 1 package built:

- rustdesk

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- libsciter
- rustdesk-flutter

  :white_check_mark: 1 package built:

- rustdesk

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
