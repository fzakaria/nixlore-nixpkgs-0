From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-saturn: 0-unstable-2026-10-21 -> 0-unstable-2026-11-02
Date: Sat, 07 Nov 2026 08:06:06 +0000
Message-ID: <584141.c6704275958@nixpkgs.nixlore.dev>
In-Reply-To: <584141@nixpkgs.nixlore.dev>
References: <584141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584141#issuecomment-6704275958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584141`
Commit: [`dae4eae944b1c16f5a002916bc8c95a639067ff8`](https://github.com/NixOS/nixpkgs/commit/dae4eae944b1c16f5a002916bc8c95a639067ff8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dae4eae944b1c16f5a002916bc8c95a639067ff8..pull/584141/head))
Merge: [`8a9286fdde14952f44ab07b24280f42923db769b`](https://github.com/NixOS/nixpkgs/commit/8a9286fdde14952f44ab07b24280f42923db769b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349469337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcadg7cqzby7g1m758s5zikqi1w9dkaj-retroarch-with-cores-1.22.2 \
  /nix/store/kg9g2g6dj0268nmql40av1gpkz01sxwn-retroarch-with-cores-1.22.2 \
  /nix/store/07rgkwvkqmsrnk7xnbd91s29df3daj3k-libretro-mednafen-saturn-0-unstable-2026-11-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1gqqd03ljaywljvkad2819162if2db0-retroarch-with-cores-1.22.2 \
  /nix/store/k7yj2aryr8qk8aakw72prys8pa7bmiya-retroarch-with-cores-1.22.2 \
  /nix/store/qxrzl07yr5qanmq8s3n2hwzqahg945n0-libretro-mednafen-saturn-0-unstable-2026-11-02
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-saturn
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-saturn
- retroarch-free
- retroarch-full
