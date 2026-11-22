From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.echo: 0.16.0 -> 0.17.0
Date: Sun, 22 Nov 2026 08:57:45 +0000
Message-ID: <591583.c7076843115@nixpkgs.nixlore.dev>
In-Reply-To: <591583@nixpkgs.nixlore.dev>
References: <591583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591583#issuecomment-7076843115
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591583`
Commit: [`afde2ee8095d56b22b23c3d638c18ff9d884e2ef`](https://github.com/NixOS/nixpkgs/commit/afde2ee8095d56b22b23c3d638c18ff9d884e2ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afde2ee8095d56b22b23c3d638c18ff9d884e2ef..pull/591583/head))
Merge: [`1264da02c8d8fdaeaa6441a7d0d932898a71670a`](https://github.com/NixOS/nixpkgs/commit/1264da02c8d8fdaeaa6441a7d0d932898a71670a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004495517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i41zkckblrx8jlj3gidpxgr14gkzd2z4-python3.13-echo-0.17.0 \
  /nix/store/1rvkm2gvcp80hpnm2g8pnwsfv12dgh7q-python3.14-echo-0.17.0 \
  /nix/store/qad8qgnzhs6q9854ns5n8z9lyj1qz0l8-python3.13-echo-0.17.0-dist \
  /nix/store/32n1hmx4fja8sww6ngwnynay2fl8pilk-python3.14-echo-0.17.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5522pz15x0fiwnhlnxvxgc53vbknw51m-python3.13-echo-0.17.0 \
  /nix/store/sl57ghwpndlimfbi0nz67yyrp9mls898-python3.14-echo-0.17.0-dist \
  /nix/store/dq7jd7yhyk64lxhpsvym528v4l6kksr8-python3.14-echo-0.17.0 \
  /nix/store/3hvv72s81bnbyglpkgncmfs696ncqhi0-python3.13-echo-0.17.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86f5krdyw8r0js60xp3fm7rn862wxkh2-python3.13-echo-0.17.0-dist \
  /nix/store/b6qmimbxdli64k7zh3q00dnvb3hzfxbf-python3.14-echo-0.17.0 \
  /nix/store/47vkjr40sxw5kd68a7dq77awk7fp3h7b-python3.14-echo-0.17.0-dist \
  /nix/store/dmxv7m2bay81zk4jzbbk1091aflnczzk-python3.13-echo-0.17.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.glueviz
- python314Packages.glueviz

  :white_check_mark: 2 packages built:

- python313Packages.echo
- python314Packages.echo

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.glueviz
- python313Packages.glueviz

  :white_check_mark: 2 packages built:

- python313Packages.echo
- python314Packages.echo

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.glueviz
- python314Packages.glueviz

  :white_check_mark: 2 packages built:

- python313Packages.echo
- python314Packages.echo
