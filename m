From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mrboom: 0-unstable-2026-03-31 -> 0-unstable-2026-06-25
Date: Tue, 03 Nov 2026 05:27:13 +0000
Message-ID: <582344.c6596209655@nixpkgs.nixlore.dev>
In-Reply-To: <582344@nixpkgs.nixlore.dev>
References: <582344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582344#issuecomment-6596209655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582344`
Commit: [`8132c322415f184b89efb6dbe0886fb73edcdfa4`](https://github.com/NixOS/nixpkgs/commit/8132c322415f184b89efb6dbe0886fb73edcdfa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8132c322415f184b89efb6dbe0886fb73edcdfa4..pull/582344/head))
Merge: [`72fc8a83ef871b4958e1ba4a63f10473c67c51be`](https://github.com/NixOS/nixpkgs/commit/72fc8a83ef871b4958e1ba4a63f10473c67c51be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41577797292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zx1gmd8lw9kdqv9x22gnp3kxznrbsha3-libretro-mrboom-0-unstable-2026-06-25 \
  /nix/store/ns3qh63mbz1556fr11il4ipmrvi5ca50-retroarch-with-cores-1.22.2 \
  /nix/store/0ihsmxidmv09bgrw4y1swi3b3wim3n0d-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4mqamdgxigm3d52569f3231vbp00j35-retroarch-with-cores-1.22.2 \
  /nix/store/m9qb44skh03f8ic9405fk1gynyz03ank-libretro-mrboom-0-unstable-2026-06-25 \
  /nix/store/7gwcjh8aqvrwx1whmy9s5h03nid9kxf3-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.mrboom
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.mrboom
- retroarch-free
- retroarch-full
