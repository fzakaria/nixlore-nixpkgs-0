From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reolink-aio: 0.23.0 -> 0.23.2
Date: Sat, 21 Nov 2026 23:10:54 +0000
Message-ID: <591182.c7070699897@nixpkgs.nixlore.dev>
In-Reply-To: <591182@nixpkgs.nixlore.dev>
References: <591182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591182#issuecomment-7070699897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591182`
Commit: [`f53a113cde854ef48376e014a8f4a0c56bc84109`](https://github.com/NixOS/nixpkgs/commit/f53a113cde854ef48376e014a8f4a0c56bc84109) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f53a113cde854ef48376e014a8f4a0c56bc84109..pull/591182/head))
Merge: [`a21dd0cc46d709ba961ef53cae0f6b378d01370e`](https://github.com/NixOS/nixpkgs/commit/a21dd0cc46d709ba961ef53cae0f6b378d01370e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44958769013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3s60qbvrkcwiy1pv62ygfnr902nmqd35-python3.14-reolink-aio-0.23.1-dist \
  /nix/store/9nliknhlp50ssynrg3px60qzrd1r5ipg-python3.14-reolink-aio-0.23.1 \
  /nix/store/9rlxqm7py2fc03rdq5y6887chbwhfs6j-python3.13-reolink-aio-0.23.1-dist \
  /nix/store/h7hs7zb6ip8s8mwcknjmzc104q8p1pxq-python3.13-reolink-aio-0.23.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32q07kl5kc1l2r6087s1q7bzv6lgm09h-python3.14-reolink-aio-0.23.1-dist \
  /nix/store/yh8h3h7mfw134apri0sgv5m029wl4d4w-python3.13-reolink-aio-0.23.1 \
  /nix/store/im1c5q8d80pq7ccfr0yvj9nwlr186kkc-python3.14-reolink-aio-0.23.1 \
  /nix/store/ixr7qafb5fivaljgrmzsjnxyaa7iwf9g-python3.13-reolink-aio-0.23.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4w2vn4j5arjy0295c3kx0frhpz689n8-python3.14-reolink-aio-0.23.1-dist \
  /nix/store/f6pkw0v74fw03pwbs36bi5xy35csm1wv-python3.13-reolink-aio-0.23.1 \
  /nix/store/ii24fv90yrm2iqwzh8kf0qginn9wm95n-python3.14-reolink-aio-0.23.1 \
  /nix/store/hv89fm4acbk7bc5rh4vjnsxaqcgx7zwh-python3.13-reolink-aio-0.23.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.reolink

  :white_check_mark: 2 packages built:

- python313Packages.reolink-aio
- python314Packages.reolink-aio

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.reolink

  :white_check_mark: 2 packages built:

- python313Packages.reolink-aio
- python314Packages.reolink-aio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.reolink-aio
- python314Packages.reolink-aio
