From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanomsg: 1.0-unstable-2018-05-28 -> 1.0
Date: Fri, 27 Nov 2026 03:53:11 +0000
Message-ID: <593929.c7209348641@nixpkgs.nixlore.dev>
In-Reply-To: <593929@nixpkgs.nixlore.dev>
References: <593929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593929#issuecomment-7209348641
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593929`
Commit: [`84dedbc736bf917d8a4c6f951599c16367bca130`](https://github.com/NixOS/nixpkgs/commit/84dedbc736bf917d8a4c6f951599c16367bca130) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84dedbc736bf917d8a4c6f951599c16367bca130..pull/593929/head))
Merge: [`acf05772fcbee51a3a79165dcb0a3c3f5d2dab22`](https://github.com/NixOS/nixpkgs/commit/acf05772fcbee51a3a79165dcb0a3c3f5d2dab22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935984543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4d6k9mchjdi5hvqw916v38zff2zndqxv-python3.13-nanomsg-1.0 \
  /nix/store/cfq1aq57261xr5s8d5mnrv50vlfq3yni-python3.13-nanomsg-1.0-dist \
  /nix/store/1jblb6x39m4glzgry18jn11v42s1ng8f-python3.14-nanomsg-1.0 \
  /nix/store/bx9b2yan35y2qwfmkc730l3aj7gr52kl-python3.14-nanomsg-1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hl1cy6rc21p3qjzzz84g1d3w4bj38kxn-python3.14-nanomsg-1.0-dist \
  /nix/store/m20cvm9arcr2wswjvxysfxddr4v2b146-python3.13-nanomsg-1.0 \
  /nix/store/y8rk3xivf3x2011yfzcwr2ps76my0yfi-python3.14-nanomsg-1.0 \
  /nix/store/d6ics24dqd06fqb52ipjbngpmsd27xa7-python3.13-nanomsg-1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pvp1gl4la1p7hqg29689dhv3jcj2cqgx-python3.14-nanomsg-1.0-dist \
  /nix/store/86xhph0m9v471caxda7qki9dxblgacr0-python3.13-nanomsg-1.0 \
  /nix/store/dgblc329jgg6kpj78f17pd1s447003c1-python3.13-nanomsg-1.0-dist \
  /nix/store/cl9jzg2v070fbs5fnfvnxzsjc7bi8wnz-python3.14-nanomsg-1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nanomsg
- python314Packages.nanomsg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.nanomsg
- python313Packages.nanomsg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.nanomsg
- python314Packages.nanomsg
