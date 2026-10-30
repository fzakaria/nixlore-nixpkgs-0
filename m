From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cglm: 0.9.6 -> 0.9.7
Date: Fri, 30 Oct 2026 11:43:42 +0000
Message-ID: <579000.c6521821005@nixpkgs.nixlore.dev>
In-Reply-To: <579000@nixpkgs.nixlore.dev>
References: <579000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579000#issuecomment-6521821005
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579000`
Commit: [`a26d87bc2fe141d0827cf03b7ebf8deceee12350`](https://github.com/NixOS/nixpkgs/commit/a26d87bc2fe141d0827cf03b7ebf8deceee12350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a26d87bc2fe141d0827cf03b7ebf8deceee12350..pull/579000/head))
Merge: [`2862094d4948a7a02f6baba9a5dd2ed8f7790ac0`](https://github.com/NixOS/nixpkgs/commit/2862094d4948a7a02f6baba9a5dd2ed8f7790ac0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41048691787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfhcl65jz9pkh49zqvyvfhik2i2f9ndh-fsv-3.0 \
  /nix/store/86zylr1i5acfhqjh0hwxx2sn6mabydnk-cglm-0.9.7 \
  /nix/store/l1w4xrawnad24ffbvdksp5031w1s8f4y-taisei-1.4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fp8mkiiyyf7n2bm31np04gj58ksxk0s-fsv-3.0 \
  /nix/store/7063xdv3hs7vk5m92cnnps6042myz9jd-cglm-0.9.7 \
  /nix/store/sabl0ivsn6skfz5nijpnjgvzkw51cn6v-taisei-1.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0ylp04xvcjw9vbhcn6s2ds60zlykngr-cglm-0.9.7 \
  /nix/store/wg27i88pxfmlxkn2391kn1ag934m2c80-taisei-1.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cglm
- fsv
- taisei

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- cglm
- fsv
- taisei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cglm
- taisei
