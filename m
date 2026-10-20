From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.beetle-vb: 0-unstable-2026-08-23 -> 0-unstable-2026-10-12
Date: Tue, 20 Oct 2026 15:50:33 +0000
Message-ID: <573068.c6295009845@nixpkgs.nixlore.dev>
In-Reply-To: <573068@nixpkgs.nixlore.dev>
References: <573068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573068#issuecomment-6295009845
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573068`
Commit: [`416db50c88181432276f4b2608ec362a4d60bed7`](https://github.com/NixOS/nixpkgs/commit/416db50c88181432276f4b2608ec362a4d60bed7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/416db50c88181432276f4b2608ec362a4d60bed7..pull/573068/head))
Merge: [`e65588980eeeac6833dc7292bd55ec2814d06994`](https://github.com/NixOS/nixpkgs/commit/e65588980eeeac6833dc7292bd55ec2814d06994)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39446345821/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6m6kl7hhcv35n53bpzkhx1lwlqf8mwnh-libretro-mednafen-vb-0-unstable-2026-10-09 \
  /nix/store/rhrsir357r51mf7640psf3bjv7f53pxc-retroarch-with-cores-1.22.2 \
  /nix/store/w4hqrv69yz45fk2r0ayw0gy9f75hlbnd-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dj77fhk3v9rzsrp78s9v6kifiazc0r2z-retroarch-with-cores-1.22.2 \
  /nix/store/7da53260b3c2vk0jr764s4wafisw7zi2-retroarch-with-cores-1.22.2 \
  /nix/store/qnzv90yrj6bjrd79cirf1wnfz0gc2lid-libretro-mednafen-vb-0-unstable-2026-10-09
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

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
