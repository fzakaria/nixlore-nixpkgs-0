From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.puae: 0-unstable-2026-10-07 -> 0-unstable-2026-10-28
Date: Fri, 30 Oct 2026 06:59:53 +0000
Message-ID: <579962.c6516947298@nixpkgs.nixlore.dev>
In-Reply-To: <579962@nixpkgs.nixlore.dev>
References: <579962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579962#issuecomment-6516947298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579962`
Commit: [`fbc7ace386daeb440bc77d8fcc9ced62df0f91d8`](https://github.com/NixOS/nixpkgs/commit/fbc7ace386daeb440bc77d8fcc9ced62df0f91d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbc7ace386daeb440bc77d8fcc9ced62df0f91d8..pull/579962/head))
Merge: [`23f4658efe24e6f5ec1673a7f3cb4a0a04302905`](https://github.com/NixOS/nixpkgs/commit/23f4658efe24e6f5ec1673a7f3cb4a0a04302905)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010248969/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6547ss27szf97i9m6qla3i07h5k8ppr-retroarch-with-cores-1.22.2 \
  /nix/store/qvxxh92j6pz0hrwpkw77m0lg0k6s64ky-retroarch-with-cores-1.22.2 \
  /nix/store/58p58xazj02g7i1xqhymzyaniprwxy37-libretro-puae-0-unstable-2026-10-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v33j9k727hdvvjzk698nkgcmjyhgvir1-retroarch-with-cores-1.22.2 \
  /nix/store/844d2phny2ynwfy9vsz6nw2vxb9s5vas-libretro-puae-0-unstable-2026-10-28 \
  /nix/store/hcnq84xscwkfnzaspmyi7n2wj12lbw1m-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.puae
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.puae
- retroarch-free
- retroarch-full
