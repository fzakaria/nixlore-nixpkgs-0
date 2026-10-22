From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nats-py: 2.15.0 -> 2.16.0
Date: Thu, 22 Oct 2026 03:51:37 +0000
Message-ID: <566603.c6332244664@nixpkgs.nixlore.dev>
In-Reply-To: <566603@nixpkgs.nixlore.dev>
References: <566603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566603#issuecomment-6332244664
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566603`
Commit: [`978b5e57cf12070e59a02340f4f3bc35cd7a94c6`](https://github.com/NixOS/nixpkgs/commit/978b5e57cf12070e59a02340f4f3bc35cd7a94c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/978b5e57cf12070e59a02340f4f3bc35cd7a94c6..pull/566603/head))
Merge: [`cf2e51e27eb09b6249b63387b45d2d27474d8c73`](https://github.com/NixOS/nixpkgs/commit/cf2e51e27eb09b6249b63387b45d2d27474d8c73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39708964671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw4sdn6nl2gi67s2yl72fc7m0jyj1lag-python3.13-nats-py-2.16.0 \
  /nix/store/90ffhi045f44g74vzpv7bn0z44ifpzic-python3.14-nats-py-2.16.0-dist \
  /nix/store/qvqhr0mx0z2gnjhkpqqqkv1xsp67kyi4-python3.14-nats-py-2.16.0 \
  /nix/store/21xi1zyl2zfviha2lxzalg6m84ns0d03-python3.13-nats-py-2.16.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x158ak3k4r5wjdv7150v3xmnvflbafxp-python3.14-nats-py-2.16.0-dist \
  /nix/store/jmm4pv816y3nfnl9amdk19sy8b2avad0-python3.14-nats-py-2.16.0 \
  /nix/store/cj2nz1ryjb1f7nnj2m45h659hizlpkih-python3.13-nats-py-2.16.0-dist \
  /nix/store/bx87szg54q48smx1hsh98a8mq65s6ckq-python3.13-nats-py-2.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.nats-py
- python313Packages.nats-py

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.nats-py
- python313Packages.nats-py

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.nats-py
- python314Packages.nats-py
