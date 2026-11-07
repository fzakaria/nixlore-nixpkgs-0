From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: 0.0.360 -> 0.0.365
Date: Sat, 07 Nov 2026 08:12:06 +0000
Message-ID: <584179.c6704337087@nixpkgs.nixlore.dev>
In-Reply-To: <584179@nixpkgs.nixlore.dev>
References: <584179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584179#issuecomment-6704337087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584179`
Commit: [`313f92ce2d3027a622b7726b200461b9a3d9cf93`](https://github.com/NixOS/nixpkgs/commit/313f92ce2d3027a622b7726b200461b9a3d9cf93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/313f92ce2d3027a622b7726b200461b9a3d9cf93..pull/584179/head))
Merge: [`bb68f35e30b1a3950ecae166a78856844b6686ae`](https://github.com/NixOS/nixpkgs/commit/bb68f35e30b1a3950ecae166a78856844b6686ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42354099517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7bbb7s9vwdpslq338f2mbrdx24r8ljd-daktari-0.0.363 \
  /nix/store/w2gcq9m3qh6h9n2iw0jn04fyy8qr16m8-daktari-0.0.363-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qba2ngyvmx62ydrb5qy5s2x0i9im587p-daktari-0.0.363 \
  /nix/store/b16w1lfxmw1ck00dzbz0ck3ibr7i376q-daktari-0.0.363-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lb30ma21hrg3x40l7imlhnsf78la9573-daktari-0.0.363 \
  /nix/store/rcbqysqrjz31kz6cpsg6axp9fpwpgwih-daktari-0.0.363-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- daktari

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- daktari

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- daktari
