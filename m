From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lln-libparse: 0-unstable-2025-08-30 -> 0-unstable-2026-11-03
Date: Fri, 13 Nov 2026 07:00:12 +0000
Message-ID: <587526.c6846454943@nixpkgs.nixlore.dev>
In-Reply-To: <587526@nixpkgs.nixlore.dev>
References: <587526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587526#issuecomment-6846454943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587526`
Commit: [`09bff26a220d5871dc1a227373ab53720ddc5897`](https://github.com/NixOS/nixpkgs/commit/09bff26a220d5871dc1a227373ab53720ddc5897) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09bff26a220d5871dc1a227373ab53720ddc5897..pull/587526/head))
Merge: [`ead1c77565b69fc972c3cae28b1269a9459e09cc`](https://github.com/NixOS/nixpkgs/commit/ead1c77565b69fc972c3cae28b1269a9459e09cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43381842119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cw7nbvhfql0xqd1las3gagyh7hxx2ri4-python3.13-lln-libparse-0-unstable-2026-11-03 \
  /nix/store/j6pz9nnabxdzr3w4scbl3fdd8hsbxacm-python3.14-lln-libparse-0-unstable-2026-11-03 \
  /nix/store/aak3vx58401ghli722n1pf6vkfw4vnvm-python3.14-lln-libparse-0-unstable-2026-11-03-dist \
  /nix/store/y178zwbcz6npzxj5nhabjg8821gav310-python3.13-lln-libparse-0-unstable-2026-11-03-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bv3k79j9p9kqafkl79d7062l7j0nzjn2-python3.13-lln-libparse-0-unstable-2026-11-03-dist \
  /nix/store/b9pf42cbk97dr48f61z4dwdxf52bxgkv-python3.14-lln-libparse-0-unstable-2026-11-03 \
  /nix/store/0avmqa0wm3hv1s0c26lx1vjwi9sdbac8-python3.14-lln-libparse-0-unstable-2026-11-03-dist \
  /nix/store/ykg2h75hr3bm390852v8gqrh9dvkkk34-python3.13-lln-libparse-0-unstable-2026-11-03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/67mvizivys6l182gnb45q79h74w9dpwn-python3.13-lln-libparse-0-unstable-2026-11-03-dist \
  /nix/store/vam5pw8jx2qv2jkydawx1cnv9fl3gj5k-python3.14-lln-libparse-0-unstable-2026-11-03-dist \
  /nix/store/zsx4wpbv8z010ja06mqii22a61qdpwyi-python3.14-lln-libparse-0-unstable-2026-11-03 \
  /nix/store/9pjwwm6s2ad2phqcjk7mfy54xrhg5922-python3.13-lln-libparse-0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python314Packages.lln-libparse
- python313Packages.lln-libparse

---
### `aarch64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python314Packages.lln-libparse
- python313Packages.lln-libparse

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python313Packages.lln-libparse
- python314Packages.lln-libparse
