From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-supergrafx: 0-unstable-2026-04-20 -> 0-unstable-2026-10-06
Date: Tue, 20 Oct 2026 10:43:59 +0000
Message-ID: <573907.c6289104628@nixpkgs.nixlore.dev>
In-Reply-To: <573907@nixpkgs.nixlore.dev>
References: <573907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573907#issuecomment-6289104628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573907`
Commit: [`e80eeb6250e7f54edcae359a8b29f19a7472ce18`](https://github.com/NixOS/nixpkgs/commit/e80eeb6250e7f54edcae359a8b29f19a7472ce18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e80eeb6250e7f54edcae359a8b29f19a7472ce18..pull/573907/head))
Merge: [`afa963648610f55682ca2337c2effce1e4fa81fa`](https://github.com/NixOS/nixpkgs/commit/afa963648610f55682ca2337c2effce1e4fa81fa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39402091465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j03mbm5w1kjvplw722mgrb98344n7di-retroarch-with-cores-1.22.2 \
  /nix/store/8wh7il0nfv7gcya1k412rp5b8gg61hz3-retroarch-with-cores-1.22.2 \
  /nix/store/ph3rm8w4yqzd5mwngsajqadhkm57v98y-libretro-mednafen-supergrafx-0-unstable-2026-10-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cxyn683pgd5bc6pxizmbqkd42s3k9dpj-retroarch-with-cores-1.22.2 \
  /nix/store/psr3kcjhs5kcp8dd1im5zrvc0pinqlqd-libretro-mednafen-supergrafx-0-unstable-2026-10-06 \
  /nix/store/406wb01apwnzfcb3hi8vz9y3yzv2wzgr-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-supergrafx
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.beetle-supergrafx
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
