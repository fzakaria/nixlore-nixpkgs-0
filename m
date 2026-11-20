From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: 6.5.6 -> 7.0
Date: Fri, 20 Nov 2026 21:30:03 +0000
Message-ID: <590086.c7051081873@nixpkgs.nixlore.dev>
In-Reply-To: <590086@nixpkgs.nixlore.dev>
References: <590086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590086#issuecomment-7051081873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590086`
Commit: [`81907f27ca45413e12864e13447db258178809a2`](https://github.com/NixOS/nixpkgs/commit/81907f27ca45413e12864e13447db258178809a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81907f27ca45413e12864e13447db258178809a2..pull/590086/head))
Merge: [`bfe6e53c047cfe604b7ad89587ffe142c0155f24`](https://github.com/NixOS/nixpkgs/commit/bfe6e53c047cfe604b7ad89587ffe142c0155f24)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44819057917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hid03xj27r9aylvlvcf8byiqpffkpvxg-xpra-7.0-dist \
  /nix/store/my25kh6a9xbmi19flhdyr6x8an63sxkd-xpra-7.0 \
  /nix/store/h8w4z83jh0zv51j98z64kr6qfyijhv92-xpra-7.0-dist \
  /nix/store/94hdgpgbwsjhclrc68crh6jngv3h9jph-xpra-7.0 \
  /nix/store/yv4xgg1rqs344vlnzw3bdwjybqd120dv-x11docker-7.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2wyp7a08g013zyf0a7c5c7xpihcnri7-xpra-7.0 \
  /nix/store/8l5p6qnfy7n9yw0p9nkgxgz3rb5jdcnz-xpra-7.0-dist \
  /nix/store/m15cn89ssd6jr7l0rnyjfzpp8hddllbx-x11docker-7.8.0 \
  /nix/store/ljh3gn56n36avjmdxw2gn1ffwrik9r8g-xpra-7.0-dist \
  /nix/store/4dm3hkwmsslmlcs91s02rffsqgc78l4n-xpra-7.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- xpra
- x11docker
- xpraWithNvenc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- x11docker
- xpra
- xpraWithNvenc
