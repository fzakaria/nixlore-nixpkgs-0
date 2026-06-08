From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.px68k: init at 0-unstable-2026-04-20
Date: Mon, 08 Jun 2026 17:16:43 +0000
Message-ID: <529325.c4651527781@nixpkgs.nixlore.dev>
In-Reply-To: <529325@nixpkgs.nixlore.dev>
References: <529325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529325#issuecomment-4651527781
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529325`
Commit: [`d6227bbbf08c28fb0989ba657f19ce547324112c`](https://github.com/NixOS/nixpkgs/commit/d6227bbbf08c28fb0989ba657f19ce547324112c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6227bbbf08c28fb0989ba657f19ce547324112c..pull/529325/head))
Merge: [`ad76317e86553b6db3d2a7a3b359caaee34ee7ce`](https://github.com/NixOS/nixpkgs/commit/ad76317e86553b6db3d2a7a3b359caaee34ee7ce)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/27151344503

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529325-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/xm8287c00w1qw9a0f1lz8p1wdjxqhivb-libretro-px68k-0-unstable-2026-04-20 \
  /nix/store/gxiw75p0is7p56l2lpwy6alm09wp4s2w-retroarch-with-cores-1.22.2 \
  /nix/store/axw01ld89r0v9cpkn2wsmkcw0iv08mvz-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529325-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/1hkrcd4p8i5p4fpjg12qrmp8rimkh3bl-libretro-px68k-0-unstable-2026-04-20 \
  /nix/store/rh9pb8p8b0fkx3dg9zdv9bgc7c1iq7gl-retroarch-with-cores-1.22.2 \
  /nix/store/3c0hz52rhzivlrhj6zf7fhrv3sdz5zvi-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.px68k
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.px68k
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
