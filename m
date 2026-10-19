From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.vecx: 0-unstable-2026-04-11 -> 0-unstable-2026-10-16
Date: Mon, 19 Oct 2026 12:34:12 +0000
Message-ID: <575632.c6267317418@nixpkgs.nixlore.dev>
In-Reply-To: <575632@nixpkgs.nixlore.dev>
References: <575632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575632#issuecomment-6267317418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575632`
Commit: [`381a92851f53f191075b005412d9cc797a820193`](https://github.com/NixOS/nixpkgs/commit/381a92851f53f191075b005412d9cc797a820193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/381a92851f53f191075b005412d9cc797a820193..pull/575632/head))
Merge: [`da558d0384de20d383ccb140ab3eb53bc6ef4a07`](https://github.com/NixOS/nixpkgs/commit/da558d0384de20d383ccb140ab3eb53bc6ef4a07)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39245329918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7qdzz4jckc36bm7rk5fjrzrw5kb1ypa-libretro-vecx-0-unstable-2026-10-16 \
  /nix/store/54gjci0v9ra5pys4k6w0qqk74qhnbigw-retroarch-with-cores-1.22.2 \
  /nix/store/ppik4v16xjy92vab2hvbdjfvmw9vbxzg-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9z3fjhgj0405si52k56493arjif7wvw8-retroarch-with-cores-1.22.2 \
  /nix/store/4s4m1axmdrkdcv9jgj16ds9b71chwjva-libretro-vecx-0-unstable-2026-10-16 \
  /nix/store/p7kgkdn9z6p9dcjk8jzi5ixn2aqy0mcx-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.vecx
- retroarch-full
- retroarch-free

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.vecx
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
