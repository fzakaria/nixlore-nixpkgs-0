From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.snes9x2005: 0-unstable-2026-07-22 -> 0-unstable-2026-09-26
Date: Thu, 22 Oct 2026 10:11:08 +0000
Message-ID: <568231.c6338232246@nixpkgs.nixlore.dev>
In-Reply-To: <568231@nixpkgs.nixlore.dev>
References: <568231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568231#issuecomment-6338232246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568231`
Commit: [`f31ea6eb2e72bf4ec4c7cc7f8f3b9b9174c9dc8d`](https://github.com/NixOS/nixpkgs/commit/f31ea6eb2e72bf4ec4c7cc7f8f3b9b9174c9dc8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f31ea6eb2e72bf4ec4c7cc7f8f3b9b9174c9dc8d..pull/568231/head))
Merge: [`ba19e8242642b52209d1f69774be3b62023f13e0`](https://github.com/NixOS/nixpkgs/commit/ba19e8242642b52209d1f69774be3b62023f13e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39670206557/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6qw28qp9isl97qk45kr2sfxssgj5zcn0-libretro-snes9x2005-plus-0-unstable-2026-09-26 \
  /nix/store/fhnj60v2006s995sysxpclhfvc3i0mm8-retroarch-with-cores-1.22.2 \
  /nix/store/7791m5v8m55zj2nca0lmqp9izr44xky6-libretro-snes9x2005-0-unstable-2026-09-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcj5vmn4ld6bw2np8khln4xasc52caaw-libretro-snes9x2005-plus-0-unstable-2026-09-26 \
  /nix/store/l0lz9i9xhb6x5lzh2njlq5g9jni26zi1-libretro-snes9x2005-0-unstable-2026-09-26 \
  /nix/store/9rp99vxb2aaqzzp0mfdnf54w27yk9x83-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.snes9x2005-plus
- libretro.snes9x2005
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.snes9x2005-plus
- libretro.snes9x2005
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
