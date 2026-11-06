From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro-shaders-slang: 0-unstable-2026-08-25 -> 0-unstable-2026-11-04
Date: Fri, 06 Nov 2026 02:36:43 +0000
Message-ID: <583506.c6675337412@nixpkgs.nixlore.dev>
In-Reply-To: <583506@nixpkgs.nixlore.dev>
References: <583506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583506#issuecomment-6675337412
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583506`
Commit: [`a5e42723a4b808b9ab8403445fe0794ce5179d9d`](https://github.com/NixOS/nixpkgs/commit/a5e42723a4b808b9ab8403445fe0794ce5179d9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5e42723a4b808b9ab8403445fe0794ce5179d9d..pull/583506/head))
Merge: [`ccc611428ab736f805d95c7e20611f0f9ee8427a`](https://github.com/NixOS/nixpkgs/commit/ccc611428ab736f805d95c7e20611f0f9ee8427a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42149702975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3x0wf8gi4rh228j73nk6dq16i1zfvsv-ares-148 \
  /nix/store/v3r055vfpgxxfx374fn0ygwa2jivgxj6-libretro-shaders-slang-0-unstable-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5iyh9w1i5jixjm7rzq3fp4d3cpkmdfhc-ares-148 \
  /nix/store/hldsdzj6mf13c6ix741l50cbfj5ln6qv-libretro-shaders-slang-0-unstable-2026-11-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nli603gz3xi768bgxasvqiprl06ayf5c-ares-148 \
  /nix/store/zv3z208fwlcfa59i4360pdfaamiy0kn4-libretro-shaders-slang-0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro-shaders-slang
- ares

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro-shaders-slang
- ares

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ares
- libretro-shaders-slang
