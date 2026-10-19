From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.genesis-plus-gx: 0-unstable-2026-10-02 -> 0-unstable-2026-10-16
Date: Mon, 19 Oct 2026 12:34:15 +0000
Message-ID: <575627.c6267318471@nixpkgs.nixlore.dev>
In-Reply-To: <575627@nixpkgs.nixlore.dev>
References: <575627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575627#issuecomment-6267318471
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575627`
Commit: [`deef70f862563d56e80bbe0fe32697f3725c3bd6`](https://github.com/NixOS/nixpkgs/commit/deef70f862563d56e80bbe0fe32697f3725c3bd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/deef70f862563d56e80bbe0fe32697f3725c3bd6..pull/575627/head))
Merge: [`6e4e569b686ca0610676b6976ec489a7cf05b840`](https://github.com/NixOS/nixpkgs/commit/6e4e569b686ca0610676b6976ec489a7cf05b840)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39245538417/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk6f4xyv20z3kbba10briciqlmd80cr2-retroarch-with-cores-1.22.2 \
  /nix/store/pdh32238l7da2lx9a2nvr7vgr8227dr3-libretro-genesis-plus-gx-0-unstable-2026-10-16 \
  /nix/store/jybdw5baci5zcklqvi6yk97jjjlzzcn2-kodi-kodi-libretro-genplus-1.7.4.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4449rbcmz975c8c8q0r84yrhhglbkam-libretro-genesis-plus-gx-0-unstable-2026-10-16 \
  /nix/store/1wzvjiv3y997jkdk72ajhb9wmsy5rbif-retroarch-with-cores-1.22.2 \
  /nix/store/7zb5cx2xiyrah2jg1qazg71l9sayzgy4-kodi-kodi-libretro-genplus-1.7.4.35
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.genesis-plus-gx
- kodiPackages.libretro-genplus
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.genesis-plus-gx
- kodiPackages.libretro-genplus
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
