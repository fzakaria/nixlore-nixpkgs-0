From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyadjoint-ad: 2026.9.0 -> 2026.10.0
Date: Wed, 21 Oct 2026 07:23:52 +0000
Message-ID: <570576.c6310466495@nixpkgs.nixlore.dev>
In-Reply-To: <570576@nixpkgs.nixlore.dev>
References: <570576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570576#issuecomment-6310466495
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570576`
Commit: [`9f515fa09cdb505f958a84a758f80c814e711ba8`](https://github.com/NixOS/nixpkgs/commit/9f515fa09cdb505f958a84a758f80c814e711ba8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f515fa09cdb505f958a84a758f80c814e711ba8..pull/570576/head))
Merge: [`c647384ae037001b2c60527ed55816ff93fdd823`](https://github.com/NixOS/nixpkgs/commit/c647384ae037001b2c60527ed55816ff93fdd823)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39560238520/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bh90wjy68dlpkvvym3np10wacpsc3pif-python3.14-pyadjoint-ad-2026.10.0-dist \
  /nix/store/x7hh61ym82288pv3gac8v5zrr26yifvv-python3.13-pyadjoint-ad-2026.10.0 \
  /nix/store/hjahri4j0aqva6pzrqym12zvra3dg350-python3.14-pyadjoint-ad-2026.10.0 \
  /nix/store/7ypx6yhy43an6244nldd1msliaqqanzy-python3.13-pyadjoint-ad-2026.10.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns3l6pzqmdbsx58ms3s38ymxw45d45y5-python3.13-pyadjoint-ad-2026.10.0-dist \
  /nix/store/1pd444sbz82ar44wrw7v2kr9x9idffia-python3.14-pyadjoint-ad-2026.10.0-dist \
  /nix/store/rg9yfp0fi0020l7vnqy1f8rk7v8wlksa-python3.13-pyadjoint-ad-2026.10.0 \
  /nix/store/vmwsv7b0ykxrxql5r4s4qw105m5hj0fh-python3.14-pyadjoint-ad-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wnyjv22hdp4186sxk2j67zicia2k8dc-python3.14-pyadjoint-ad-2026.10.0-dist \
  /nix/store/4gdf3jdgwwnd7xijawhplza2933j6fl6-python3.13-pyadjoint-ad-2026.10.0 \
  /nix/store/59fq6cjj2dbd310mm6nad7jv0qxp7ryg-python3.13-pyadjoint-ad-2026.10.0-dist \
  /nix/store/pyb149c67v5xwjjkifcyjp6wsyphh3vp-python3.13-firedrake-2026.4.1-dist \
  /nix/store/5m5ip4vs9jb7s5z7nx3hwkbimwf49p9i-python3.14-firedrake-2026.4.1-dist \
  /nix/store/2wkm77vyn09ddb56fzmi7qw8p4ly7g7w-python3.14-pyadjoint-ad-2026.10.0 \
  /nix/store/59nci6yphi9xfndav9n8rbrm4nw77q5l-python3.14-firedrake-2026.4.1 \
  /nix/store/cl3vqhz3jm7rzxnfswbaarsh56cixv33-python3.13-firedrake-2026.4.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  :white_check_mark: 2 packages built:

- python313Packages.pyadjoint-ad
- python314Packages.pyadjoint-ad

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.firedrake
- python314Packages.firedrake

  :white_check_mark: 2 packages built:

- python313Packages.pyadjoint-ad
- python314Packages.pyadjoint-ad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.firedrake
- python313Packages.pyadjoint-ad
- python314Packages.firedrake
- python314Packages.pyadjoint-ad
