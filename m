From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-psx: 0-unstable-2026-11-01 -> 0-unstable-2026-11-20
Date: Sun, 22 Nov 2026 08:47:54 +0000
Message-ID: <591595.c7076742955@nixpkgs.nixlore.dev>
In-Reply-To: <591595@nixpkgs.nixlore.dev>
References: <591595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591595#issuecomment-7076742955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591595`
Commit: [`f6e355f3b50ca7ac9318086a755fc4df2e4b2671`](https://github.com/NixOS/nixpkgs/commit/f6e355f3b50ca7ac9318086a755fc4df2e4b2671) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6e355f3b50ca7ac9318086a755fc4df2e4b2671..pull/591595/head))
Merge: [`3b52835843bba44a06ca48da93802130c352f836`](https://github.com/NixOS/nixpkgs/commit/3b52835843bba44a06ca48da93802130c352f836)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000645290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xmh27qbxs8d4nkj3dnpbs6ncg3kvcl6-libretro-mednafen-psx-0-unstable-2026-11-20 \
  /nix/store/8ydnlm2rx7sby7ch97xnf4lxl62f9x8x-libretro-mednafen-psx-hw-0-unstable-2026-11-20 \
  /nix/store/v668vx3r4hhzqnwlwrwya49dpb4m0dz3-retroarch-with-cores-1.22.2 \
  /nix/store/ma3ha8vzz45w76kmv52338nfqsjf66bh-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d64vrw8zgqx0h3dp8gn4m4la1z7pnhlj-libretro-mednafen-psx-0-unstable-2026-11-20 \
  /nix/store/fysn058qrp05f1g5nap6jbx25kbqy09b-retroarch-with-cores-1.22.2 \
  /nix/store/4v25s727jc8i2qqqvik5bp9d5a4aqsa8-libretro-mednafen-psx-hw-0-unstable-2026-11-20 \
  /nix/store/36wfina357x4qb16sbk33b3lcbgpjf1v-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libretro.beetle-psx-hw
- libretro.beetle-psx
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libretro.beetle-psx-hw
- libretro.beetle-psx
- retroarch-free
- retroarch-full
