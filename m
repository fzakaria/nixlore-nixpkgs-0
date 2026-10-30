From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-psx: 0-unstable-2026-09-21 -> 0-unstable-2026-10-28
Date: Fri, 30 Oct 2026 07:17:29 +0000
Message-ID: <570598.c6517208425@nixpkgs.nixlore.dev>
In-Reply-To: <570598@nixpkgs.nixlore.dev>
References: <570598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570598#issuecomment-6517208425
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570598`
Commit: [`fb3b1cfe51022cc4c2cbc2850ec7fdb3c28633f9`](https://github.com/NixOS/nixpkgs/commit/fb3b1cfe51022cc4c2cbc2850ec7fdb3c28633f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb3b1cfe51022cc4c2cbc2850ec7fdb3c28633f9..pull/570598/head))
Merge: [`27c17f373837dea0776d0fc37bcd6e27e0f28d75`](https://github.com/NixOS/nixpkgs/commit/27c17f373837dea0776d0fc37bcd6e27e0f28d75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014940632/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jilv2sk933myhk27snz3r8acy2jkh9na-libretro-mednafen-psx-hw-0-unstable-2026-10-28 \
  /nix/store/jszcrb205wcm4l8aicam226z3hhya0b1-libretro-mednafen-psx-0-unstable-2026-10-28 \
  /nix/store/06vq54avbc93xsa7ch8sqci4vhn7zbry-retroarch-with-cores-1.22.2 \
  /nix/store/h27k13i3w4z7423s8mkifrn8521gdhz0-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/81by9mrx32s2jfy21mgp1317qcg5fmld-libretro-mednafen-psx-0-unstable-2026-10-28 \
  /nix/store/20q51211ampqsqy0rlymgrx7qm6v18sr-retroarch-with-cores-1.22.2 \
  /nix/store/ssxcws6d7mg6zjr2yy2dap0ddxhk8mrw-libretro-mednafen-psx-hw-0-unstable-2026-10-28 \
  /nix/store/8syd7qbd7600bwi0kcfk0ixvgf0x5j6g-retroarch-with-cores-1.22.2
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
