From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.nestopia: 0-unstable-2026-10-31 -> 0-unstable-2026-11-27
Date: Sat, 28 Nov 2026 03:24:03 +0000
Message-ID: <594400.c7233044054@nixpkgs.nixlore.dev>
In-Reply-To: <594400@nixpkgs.nixlore.dev>
References: <594400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594400#issuecomment-7233044054
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594400`
Commit: [`5ca525efd420462405d43f8d0a88bbbe08fdf5e5`](https://github.com/NixOS/nixpkgs/commit/5ca525efd420462405d43f8d0a88bbbe08fdf5e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ca525efd420462405d43f8d0a88bbbe08fdf5e5..pull/594400/head))
Merge: [`a56197d35be7d34b58c52204353e6ea1d7b72a85`](https://github.com/NixOS/nixpkgs/commit/a56197d35be7d34b58c52204353e6ea1d7b72a85)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099373144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d812yzyas106abszr39qib07i676nhpb-retroarch-with-cores-1.22.2 \
  /nix/store/y7a166437gj1x86bdl403kq0z1j1ap87-retroarch-with-cores-1.22.2 \
  /nix/store/qk96gwdrmf7wagdzhz0x18mxhc5f4jdj-kodi-libretro-nestopia-1.52.0.41 \
  /nix/store/mj331rj8gpgcabmg8zzzpfr12n2ng8q4-libretro-nestopia-0-unstable-2026-11-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxxmb6fwfdncqadksc9wv7jzs301pk7n-libretro-nestopia-0-unstable-2026-11-27 \
  /nix/store/4gi02ii0ij7fz33xyqnxm5i519vv81s0-retroarch-with-cores-1.22.2 \
  /nix/store/w5ghnp1bsmcgyfc63iwnq9dlcd494wzh-retroarch-with-cores-1.22.2 \
  /nix/store/jz1s6d219wd568y6a8j6dyrsw1zh7j4b-kodi-libretro-nestopia-1.52.0.41
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libretro.nestopia
- kodiPackages.libretro-nestopia
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libretro.nestopia
- kodiPackages.libretro-nestopia
- retroarch-full
- retroarch-free
