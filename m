From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pooldose: 0.9.14 -> 0.9.15
Date: Wed, 21 Oct 2026 10:03:45 +0000
Message-ID: <569878.c6313313212@nixpkgs.nixlore.dev>
In-Reply-To: <569878@nixpkgs.nixlore.dev>
References: <569878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569878#issuecomment-6313313212
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569878`
Commit: [`acd5f1e0bb25a0fc5a90fc16431ad9f2b6654fce`](https://github.com/NixOS/nixpkgs/commit/acd5f1e0bb25a0fc5a90fc16431ad9f2b6654fce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acd5f1e0bb25a0fc5a90fc16431ad9f2b6654fce..pull/569878/head))
Merge: [`53a8ed2aefa59f5573cab9c074b3f45a5ca2f0b5`](https://github.com/NixOS/nixpkgs/commit/53a8ed2aefa59f5573cab9c074b3f45a5ca2f0b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39581130723/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbk0w5gh3xx0hpyvg6lhk9yk3y88bj9d-homeassistant-test-pooldose-2026.10.2 \
  /nix/store/c2jq6i8h40gr64mcapvrpp5gq46176dg-python3.14-python-pooldose-0.9.15-dist \
  /nix/store/dn2amnf4lkj2c6wmsvgnhrasgmrh0dcy-python3.13-python-pooldose-0.9.15-dist \
  /nix/store/s77wlsfmb0nljdnkqzaknbw9y7ccf297-python3.13-python-pooldose-0.9.15 \
  /nix/store/zsbry4manxzavh31x9l6dxmsw7p20pyj-python3.14-python-pooldose-0.9.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grvfm2w53pdcmxk9vwci8vd4f4yj23fr-python3.13-python-pooldose-0.9.15 \
  /nix/store/2y65fm6prdx0606vs92qmqi93pnpfyah-python3.14-python-pooldose-0.9.15 \
  /nix/store/rx6z4kv6jrlygwvrmzczbmbcdrl8jzxb-homeassistant-test-pooldose-2026.10.2 \
  /nix/store/j1j0gd6vgn2453il2hxrfds3w8y1mhll-python3.14-python-pooldose-0.9.15-dist \
  /nix/store/a70n79qdjq7a0kyzjff7kl5ia6nll5q6-python3.13-python-pooldose-0.9.15-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58hg1dpzs0mzrd28x8wajbm97jf8fbx5-python3.13-python-pooldose-0.9.15-dist \
  /nix/store/njvwzvhih58yp4psjp9x11jzpcygx0y0-python3.13-python-pooldose-0.9.15
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.python-pooldose
- python313Packages.python-pooldose
- tests.home-assistant-components.pooldose

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.python-pooldose
- python313Packages.python-pooldose
- tests.home-assistant-components.pooldose

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.python-pooldose

  :white_check_mark: 1 package built:

- python313Packages.python-pooldose
