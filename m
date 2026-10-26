From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-saturn: 0-unstable-2026-09-26 -> 0-unstable-2026-10-21
Date: Mon, 26 Oct 2026 22:20:17 +0000
Message-ID: <573889.c6428693590@nixpkgs.nixlore.dev>
In-Reply-To: <573889@nixpkgs.nixlore.dev>
References: <573889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573889#issuecomment-6428693590
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573889`
Commit: [`a476d5aa9fe75892b772df1885f2c28f8d2a8354`](https://github.com/NixOS/nixpkgs/commit/a476d5aa9fe75892b772df1885f2c28f8d2a8354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a476d5aa9fe75892b772df1885f2c28f8d2a8354..pull/573889/head))
Merge: [`74627a0acab7af2e7b5741844c9d0dd6e6b97015`](https://github.com/NixOS/nixpkgs/commit/74627a0acab7af2e7b5741844c9d0dd6e6b97015)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404725384/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmq5v7gd9cfd5nayhp880f42pwccma86-retroarch-with-cores-1.22.2 \
  /nix/store/ar8nqlgxwy6vq00vkmr7rxlyray8h3am-libretro-mednafen-saturn-0-unstable-2026-10-21 \
  /nix/store/224pz7bvc3n1cg97inkg457k738f5hm2-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cvb6mdvhmx6nj8aqfgwdrb5shza4vxl-retroarch-with-cores-1.22.2 \
  /nix/store/i2zwl928b6rkwghc1j6s819s2l5sp8dy-retroarch-with-cores-1.22.2 \
  /nix/store/7pdxp43814h8rbnry6v1ibmfcs17wk2c-libretro-mednafen-saturn-0-unstable-2026-10-21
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
