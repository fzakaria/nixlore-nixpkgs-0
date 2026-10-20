From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.altcha: 2.2.0 -> 2.3.0
Date: Tue, 20 Oct 2026 07:32:11 +0000
Message-ID: <574230.c6285813176@nixpkgs.nixlore.dev>
In-Reply-To: <574230@nixpkgs.nixlore.dev>
References: <574230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574230#issuecomment-6285813176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574230`
Commit: [`98ec154dfb388cad80b377fffa0d64eb4b7b3980`](https://github.com/NixOS/nixpkgs/commit/98ec154dfb388cad80b377fffa0d64eb4b7b3980) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98ec154dfb388cad80b377fffa0d64eb4b7b3980..pull/574230/head))
Merge: [`14f05c34ada53cc3248fc020f36886b7ac8b7d57`](https://github.com/NixOS/nixpkgs/commit/14f05c34ada53cc3248fc020f36886b7ac8b7d57)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39382443415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snyald6vjy4ri14djswj3ys7rpg4bbbn-python3.13-altcha-2.3.0 \
  /nix/store/jfp7zxxi85zr04yrsn2rpgipghqa0nk1-weblate-2026.9.1 \
  /nix/store/727fjpiz3ssj94m3sm9zkggj08c30vv9-python3.14-altcha-2.3.0 \
  /nix/store/1zh6lr6iva261r4hxdhyfg34jm3pfkaj-python3.13-altcha-2.3.0-dist \
  /nix/store/l5jbx2ysjc9vm4ka35ggypvf084fq4ql-weblate-2026.9.1-static \
  /nix/store/rxjc750v6szc58sfrx57as1h48gw9k8h-python3.14-altcha-2.3.0-dist \
  /nix/store/31nnxvxchl3jv6mkdnpvjbl8jb3k23d1-weblate-2026.9.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhr18p9wdn7z91j5kz7j551s0874h12k-python3.14-altcha-2.3.0 \
  /nix/store/ffmmq3zxz70dlk3dvzbxinfcslq76j16-python3.13-altcha-2.3.0-dist \
  /nix/store/fydqjjpby6vgxdhbmx9p83hnyp6fywyl-weblate-2026.9.1-static \
  /nix/store/j471d3bpjalz11sdlz81718yxj0l9ahp-python3.13-altcha-2.3.0 \
  /nix/store/xp098ba5g47imbznk42vbl365gbxlp67-python3.14-altcha-2.3.0-dist \
  /nix/store/wpbvrkhyf2r1jy721ai87ssym9vmlnbh-weblate-2026.9.1 \
  /nix/store/2w70h0xl8l7122qwpvsvd01ggka60cyf-weblate-2026.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m65h24qw4zi0qakw6x3czzjkvsqsgqin-python3.14-altcha-2.3.0 \
  /nix/store/7jmkqmfkzdxrly4rljjybv5cb74wq16n-python3.13-altcha-2.3.0 \
  /nix/store/w2dp3jnx2fmhbc77w5b6cwpa7vab88g2-python3.13-altcha-2.3.0-dist \
  /nix/store/abpf8wzhigcg0xhvcspws9zg228yhw2z-python3.14-altcha-2.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.altcha
- python314Packages.altcha
- weblate

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.altcha
- python314Packages.altcha
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.altcha
- python314Packages.altcha
