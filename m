From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka-unwrapped: 1.13.226 -> 1.13.229
Date: Fri, 06 Nov 2026 03:32:50 +0000
Message-ID: <582976.c6676137357@nixpkgs.nixlore.dev>
In-Reply-To: <582976@nixpkgs.nixlore.dev>
References: <582976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582976#issuecomment-6676137357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582976`
Commit: [`9fb165e88ecdda3219b53db53dae59d8b079373b`](https://github.com/NixOS/nixpkgs/commit/9fb165e88ecdda3219b53db53dae59d8b079373b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fb165e88ecdda3219b53db53dae59d8b079373b..pull/582976/head))
Merge: [`67efc1347f98967c492bccdbbcc66f3b10e2d542`](https://github.com/NixOS/nixpkgs/commit/67efc1347f98967c492bccdbbcc66f3b10e2d542)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42155548352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/id9qzclrx51w04mwvnpmvqz282wh2ji8-clojure-mcp-light-0.2.2 \
  /nix/store/nr0g6i5wyzlby1bjnkyxppmjmn9v82j7-neil-0.3.71 \
  /nix/store/r52ac8p1hbrcdnygiaara6cw9rrz0rwc-babashka-1.13.229 \
  /nix/store/702w0yyfhrq8xb1zbkwd5g6q5ds809dr-babashka-unwrapped-1.13.229 \
  /nix/store/ffcxihyzmrwy5aldrn5hsrkcb91kbngg-bbin-0.2.5 \
  /nix/store/6jhkswsb92ig2wjyg240v2v7dafraz5h-keylight-cli-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4lwgq56b37qvj224y2sjld7bviqapfd-neil-0.3.71 \
  /nix/store/py4irlqhfrk19c5i21jsi68mzij19gxz-babashka-1.13.229 \
  /nix/store/kyi5p3v8lnn6447bp98vaik6x08p9817-babashka-unwrapped-1.13.229 \
  /nix/store/519r95rjvqcxpq7na01k775abzjyx78x-clojure-mcp-light-0.2.2 \
  /nix/store/bch939c4417d47zr297w8w3qjfnaa09v-keylight-cli-1.0.0 \
  /nix/store/6nq2qg84mhyjyd6rp8w4044nks5pkrmv-bbin-0.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hil5npcinxxyrmxxrx6v10sn12zqc1qk-neil-0.3.71 \
  /nix/store/sh1cjnr5hxw51cs2vmmcm0g54a1lzwhj-bbin-0.2.5 \
  /nix/store/rhxqfy4lykl420qhi95z10wrjqlq0vrq-babashka-unwrapped-1.13.229 \
  /nix/store/rl4rcvhmj36118gw8qbaw61sj2hm47pz-clojure-mcp-light-0.2.2 \
  /nix/store/qhj7mdfqh89jcmfdqq8aji4mf99znlri-babashka-1.13.229 \
  /nix/store/3f61nv3gz0ahpvyh2lm0ihj21v35q1hy-keylight-cli-1.0.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :white_check_mark: 6 packages built:

- babashka-unwrapped
- bbin
- babashka
- keylight-cli
- neil
- clojure-mcp-light

---
### `aarch64-linux`

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :white_check_mark: 6 packages built:

- babashka-unwrapped
- babashka
- bbin
- neil
- keylight-cli
- clojure-mcp-light

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages blacklisted:

- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin

  :white_check_mark: 6 packages built:

- babashka
- babashka-unwrapped
- bbin
- clojure-mcp-light
- keylight-cli
- neil
