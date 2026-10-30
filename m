From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.flycast: 0-unstable-2026-10-17 -> 0-unstable-2026-10-27
Date: Fri, 30 Oct 2026 06:13:35 +0000
Message-ID: <580631.c6516303992@nixpkgs.nixlore.dev>
In-Reply-To: <580631@nixpkgs.nixlore.dev>
References: <580631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580631#issuecomment-6516303992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580631`
Commit: [`519485519d32ece79e40e30bb68b3355b42af23b`](https://github.com/NixOS/nixpkgs/commit/519485519d32ece79e40e30bb68b3355b42af23b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/519485519d32ece79e40e30bb68b3355b42af23b..pull/580631/head))
Merge: [`6ca00043db72641ed7cdcb3db910712890add24e`](https://github.com/NixOS/nixpkgs/commit/6ca00043db72641ed7cdcb3db910712890add24e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007465511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkdkkka2zvcml2zibkh8cy7r4l3wk9gk-retroarch-with-cores-1.22.2 \
  /nix/store/9kx5wy3g61m6wdg981zxs1nvncg082hy-libretro-flycast-0-unstable-2026-10-27 \
  /nix/store/ks3nz7zs6yd0pmkg2a9b9hmyvc07j3nh-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdjd16l246sh699102pm1i1s3cgq7mcr-retroarch-with-cores-1.22.2 \
  /nix/store/nrp2vyzascjv7wp2am7i21xkpnw0bbql-libretro-flycast-0-unstable-2026-10-27 \
  /nix/store/rvamd0j3kp9cbm57n57c6fkpag757ldm-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.flycast
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.flycast
- retroarch-free
- retroarch-full
