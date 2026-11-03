From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.23 -> 0.2.24
Date: Tue, 03 Nov 2026 07:10:42 +0000
Message-ID: <582031.c6597654483@nixpkgs.nixlore.dev>
In-Reply-To: <582031@nixpkgs.nixlore.dev>
References: <582031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582031#issuecomment-6597654483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582031`
Commit: [`4bf818c4d1d4b6509cb4f9b296d68438ce77570a`](https://github.com/NixOS/nixpkgs/commit/4bf818c4d1d4b6509cb4f9b296d68438ce77570a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bf818c4d1d4b6509cb4f9b296d68438ce77570a..pull/582031/head))
Merge: [`ca46a589a51da6466cbc47f4b45dd23bbfea20a2`](https://github.com/NixOS/nixpkgs/commit/ca46a589a51da6466cbc47f4b45dd23bbfea20a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592772048/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gbya3y6a0vwjsxz2wc0rcri5v95z1x7-tuntox-0.0.10.1-unstable-2025-08-27 \
  /nix/store/522bp1k71whn92pyk8gmwhp8swjgq772-qtox-1.18.5 \
  /nix/store/x2x533bsyf4ijsqbkwpj6c1i852a2r91-utox-0.18.1 \
  /nix/store/41wdsm7zi6r9hsl0qijgnfxpfqmyv869-libtoxcore-0.2.24 \
  /nix/store/7jkhvmspd7pqfq96kxjcj2f5rv47pjh4-ratox-0.4.20180303 \
  /nix/store/zanxs4ik921sd3f15hz6avr0axwayqz8-toxic-0.16.3 \
  /nix/store/q1r8byrb8njs2rcnd7xki6gn351j0cgb-toxvpn-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c09w862g60w3rhim2ll62w5ba89qmwz1-tuntox-0.0.10.1-unstable-2025-08-27 \
  /nix/store/6gz5grn2yb7n3fzr7mb8z3kxm07qw8mq-toxvpn-0-unstable-2026-11-01 \
  /nix/store/2kbmxh9krxi4gqsjbvfa6kf6bnzb2jnm-ratox-0.4.20180303 \
  /nix/store/v4ilzcg6jdw8npxzp0y6mlmxbld0ycgy-toxic-0.16.3 \
  /nix/store/0sfvq0nmapnm9zpwk2j7fy5vli5ifswx-utox-0.18.1 \
  /nix/store/b745kcp93l1zi4kxp0l7j0d9x0vj3qsa-qtox-1.18.5 \
  /nix/store/w3kjdgy61svd6njks6vff6mv1s1xpppk-libtoxcore-0.2.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rk6k7y0kzl3lxmiyqjd42i25jl2jxib-libtoxcore-0.2.24 \
  /nix/store/4njfz57r9fg0a8qq3405pr2mix53718w-tuntox-0.0.10.1-unstable-2025-08-27
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- ratox
- libtoxcore
- toxvpn
- tuntox
- utox
- toxic
- qtox

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- libtoxcore
- ratox
- toxvpn
- tuntox
- qtox
- toxic
- utox

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- toxvpn

  :white_check_mark: 2 packages built:

- libtoxcore
- tuntox
