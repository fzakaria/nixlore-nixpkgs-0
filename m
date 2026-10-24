From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-vb: 0-unstable-2026-08-23 -> 0-unstable-2026-10-12
Date: Sat, 24 Oct 2026 22:48:37 +0000
Message-ID: <573068.c6390518863@nixpkgs.nixlore.dev>
In-Reply-To: <573068@nixpkgs.nixlore.dev>
References: <573068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573068#issuecomment-6390518863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573068`
Commit: [`de0671815d95b77d3c913272fd177fcb9eb4966a`](https://github.com/NixOS/nixpkgs/commit/de0671815d95b77d3c913272fd177fcb9eb4966a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de0671815d95b77d3c913272fd177fcb9eb4966a..pull/573068/head))
Merge: [`1477e6c2407eec2d74bbca308438b91bcd6bf4b3`](https://github.com/NixOS/nixpkgs/commit/1477e6c2407eec2d74bbca308438b91bcd6bf4b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137581943/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zk7dqj34lkrppixrbc4pq5xn0aj63pkl-retroarch-with-cores-1.22.2 \
  /nix/store/wh6294dmfrb8jfwxkhfw4iywv8gb3al3-retroarch-with-cores-1.22.2 \
  /nix/store/8iinkd0lb1wjhzqvgsxsd3ycij8av85j-libretro-mednafen-vb-0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrp51air5m6g4jdc24jr0260kn4rxv01-libretro-mednafen-vb-0-unstable-2026-10-12 \
  /nix/store/2vhckbcnd4c9z01z1wyx9xw55b3n6wzs-retroarch-with-cores-1.22.2 \
  /nix/store/ha523ghhi4wzgzly2yy8rzpa6b2qsqgy-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-vb
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-vb
- retroarch-free
- retroarch-full
