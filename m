From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbyak: 7.45 -> 7.46
Date: Mon, 30 Nov 2026 22:26:51 +0000
Message-ID: <595647.c7293857738@nixpkgs.nixlore.dev>
In-Reply-To: <595647@nixpkgs.nixlore.dev>
References: <595647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595647#issuecomment-7293857738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595647`
Commit: [`3e46e714d31a01ff157ee3ba8efa04294c393dde`](https://github.com/NixOS/nixpkgs/commit/3e46e714d31a01ff157ee3ba8efa04294c393dde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e46e714d31a01ff157ee3ba8efa04294c393dde..pull/595647/head))
Merge: [`28f711d2974a852c859655233debd3e8a4258640`](https://github.com/NixOS/nixpkgs/commit/28f711d2974a852c859655233debd3e8a4258640)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46511276636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zm1f6l6m8994mvsa2ppcs3p2afpqbrxr-shadps4-0.21.0 \
  /nix/store/91k9p5b8b7vrb8jm1357qb6yw3gsimps-xbyak-7.46 \
  /nix/store/2hf5fhpc3x7s8lyrha71d9ycwrbf7fkg-shadps4-qtlauncher-0-unstable-2026-10-31 \
  /nix/store/583zrl8ww9pk6gf1dgmcqlwyjc3aa9hm-dynarmic-6.7.0-unstable-2026-05-19 \
  /nix/store/81lih9y2wx3gw9mawxhblqf2i0wni8pw-bb-launcher-16.13 \
  /nix/store/pdnh0sz6did05i7i4rwhgn8wklnzarj3-eden-0.2.1 \
  /nix/store/ci22r5hs08lgifay9dq615w2sja3gljb-azahar-2126.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86fayg4nmxhsqagpx6rnrv3c3vl68lpn-xbyak-7.46
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dhhyj6w33wgwlnjw43nlksdr9asrzd1-xbyak-7.46
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- dynarmic
- bb-launcher
- shadps4
- shadps4-qtlauncher
- xbyak
- azahar
- eden

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xbyak

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xbyak
