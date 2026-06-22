From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycaption: 2.2.22 -> 2.2.23
Date: Mon, 22 Jun 2026 01:15:35 +0000
Message-ID: <534073.c4763931166@nixpkgs.nixlore.dev>
In-Reply-To: <534073@nixpkgs.nixlore.dev>
References: <534073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534073#issuecomment-4763931166
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534073`
Commit: [`50b5699942899861b77cfe652241babce606de53`](https://github.com/NixOS/nixpkgs/commit/50b5699942899861b77cfe652241babce606de53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50b5699942899861b77cfe652241babce606de53..pull/534073/head))
Merge: [`2aa5215b19e9a66e8b0996eb5ef3c8492456c8ac`](https://github.com/NixOS/nixpkgs/commit/2aa5215b19e9a66e8b0996eb5ef3c8492456c8ac)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27923568863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ca52h0k8zrn7cn8r0krxjh5vv6kllrjl-python3.13-pycaption-2.2.23-dist \
  /nix/store/0gnmci60766w1a303zrazwjmnxakbcmq-gnomecast-unstable-2022-04-23-dist \
  /nix/store/1wrb40lr66zrdi7rvagi6adzsj9i7vg7-python3.14-pycaption-2.2.23-dist \
  /nix/store/38ygfq3sbkkdxzv78km080milcx0a6v1-gnomecast-unstable-2022-04-23 \
  /nix/store/n35k41by4h389f932fy7qr2ci98sah0m-python3.14-pycaption-2.2.23 \
  /nix/store/azd2g4dspihyvpgl65k6vydc573b6qyl-python3.13-pycaption-2.2.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ch2lyp3z44c3iq7r008cy5blrqq26wnn-python3.13-pycaption-2.2.23 \
  /nix/store/pxwwkvxprgfmsrgmwlc655qyn73vj87h-python3.13-pycaption-2.2.23-dist \
  /nix/store/86ww0bqz5rj87qk5vpxlsnx28n8md2zk-python3.14-pycaption-2.2.23-dist \
  /nix/store/f2658il5j8vi3cjbcjdgk6i07283jra9-gnomecast-unstable-2022-04-23-dist \
  /nix/store/v1m6qbqg0ms6k761v4y0mg527d59zx65-gnomecast-unstable-2022-04-23 \
  /nix/store/j4d6m3ln3b31l63vp6csdsgr0rzkjpnb-python3.14-pycaption-2.2.23
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wvg3xf6fvalfw37pcw1a3l7xhsxaqflz-python3.13-pycaption-2.2.23 \
  /nix/store/bcx910zc3rh0am1l3zkw47kvpprv3y20-python3.14-pycaption-2.2.23 \
  /nix/store/22zxfl747d2dkz4k5jcymcsn8g3ylnfg-python3.14-pycaption-2.2.23-dist \
  /nix/store/vz8ffbzy4ia1yjd9h88qazlx3n3zz1zm-python3.13-pycaption-2.2.23-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qh748i60k97nwf8h5s11kz1sl08g4ysw-python3.14-pycaption-2.2.23-dist \
  /nix/store/f0djhvaxmndgmqpv044q3995gphyj7jh-python3.13-pycaption-2.2.23-dist \
  /nix/store/nxbqwh9ldg1v0qdc1b40isq3b1f253y7-python3.14-pycaption-2.2.23 \
  /nix/store/mkvb630yhhbrwii43hqkl9a0sikvvkz5-python3.13-pycaption-2.2.23
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- gnomecast
- python313Packages.pycaption
- python314Packages.pycaption

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- gnomecast
- python313Packages.pycaption
- python314Packages.pycaption

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pycaption
- python314Packages.pycaption

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pycaption
- python314Packages.pycaption
