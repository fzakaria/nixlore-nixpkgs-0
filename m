From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioaquarite: 0.13.1 -> 0.14.0b1
Date: Sun, 22 Nov 2026 20:50:01 +0000
Message-ID: <591657.c7085580100@nixpkgs.nixlore.dev>
In-Reply-To: <591657@nixpkgs.nixlore.dev>
References: <591657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591657#issuecomment-7085580100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591657`
Commit: [`5b32da98cbf6e578716abd5ac05c39d0d59a9899`](https://github.com/NixOS/nixpkgs/commit/5b32da98cbf6e578716abd5ac05c39d0d59a9899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b32da98cbf6e578716abd5ac05c39d0d59a9899..pull/591657/head))
Merge: [`2147350d3d981a6fae36e4cbe479ae3a55589e92`](https://github.com/NixOS/nixpkgs/commit/2147350d3d981a6fae36e4cbe479ae3a55589e92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45068232149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhqn306a877byvpg1gqwnz435z2ynrhn-python3.13-aioaquarite-0.14.0b1-dist \
  /nix/store/0n996bvdmfi4b5sb0diar2zq0dfv971q-python3.14-aioaquarite-0.14.0b1-dist \
  /nix/store/1d6lcvwyb2rfrxb6jm527dsxbcx87jm9-python3.13-aioaquarite-0.14.0b1 \
  /nix/store/aav9b3jgahdirlx9ickynklqdn9d6m6j-python3.14-aioaquarite-0.14.0b1 \
  /nix/store/drlm3z1x5grp6h518xw8pikxdvdv3sd0-homeassistant-test-vistapool-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vdkliyacvz2bm7j36paylp7i9skv1j4-python3.14-aioaquarite-0.14.0b1-dist \
  /nix/store/kszb5b5v7xwp4bx73wvxwran06l95yxd-homeassistant-test-vistapool-2026.11.2 \
  /nix/store/271q8psyclvw30xsysj0x1r73hww65ik-python3.14-aioaquarite-0.14.0b1 \
  /nix/store/yb121s25jip5qrbxfmfh1nxp4v8rdq7j-python3.13-aioaquarite-0.14.0b1 \
  /nix/store/88ynx3hhnhlvflzipa30qyn30afkjk1d-python3.13-aioaquarite-0.14.0b1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bar635w2hr1pps4701yjrgb321s30yni-python3.14-aioaquarite-0.14.0b1-dist \
  /nix/store/i69z8ar83z3diavfpbqiqxq42i0a5sny-python3.14-aioaquarite-0.14.0b1 \
  /nix/store/q0z4r5gsh50masr2y3z7f38087lxmgzn-python3.13-aioaquarite-0.14.0b1-dist \
  /nix/store/7rm7hz27cr0nwwpbzixkizk14my7mxkb-python3.13-aioaquarite-0.14.0b1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aioaquarite
- python313Packages.aioaquarite
- tests.home-assistant-components.vistapool

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aioaquarite
- python313Packages.aioaquarite
- tests.home-assistant-components.vistapool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aioaquarite
- python314Packages.aioaquarite
