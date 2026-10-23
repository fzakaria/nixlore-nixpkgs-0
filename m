From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2026.07.27.00 -> 2026.09.21.00
Date: Fri, 23 Oct 2026 12:12:14 +0000
Message-ID: <553247.c6364586470@nixpkgs.nixlore.dev>
In-Reply-To: <553247@nixpkgs.nixlore.dev>
References: <553247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553247#issuecomment-6364586470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553247`
Commit: [`712070c8d4eb3eae15729669386cb44c8a04d5c8`](https://github.com/NixOS/nixpkgs/commit/712070c8d4eb3eae15729669386cb44c8a04d5c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/712070c8d4eb3eae15729669386cb44c8a04d5c8..pull/553247/head))
Merge: [`858537dc35e3de981f0b896dde548c2bb3cef727`](https://github.com/NixOS/nixpkgs/commit/858537dc35e3de981f0b896dde548c2bb3cef727)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39942961394/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nb1ddv2b2msrdxq51galsbpfxhfy2jxc-mvfst-2026.07.27.00-dev \
  /nix/store/is0hiic7ymsq7775npnmbb2kfjq1qs18-fizz-2026.07.27.00-bin \
  /nix/store/2fc24s9byvm67vx13b6c9s963d0qyfd5-folly-2026.09.21.00-dev \
  /nix/store/f32r4kcc8g9vffv4d22chp70z929zf88-fizz-2026.07.27.00 \
  /nix/store/wq5g1zmqh58cgffs96n03av8nlgvxwyn-folly-2026.09.21.00 \
  /nix/store/wiz0zs6s174b8yb02x81grysspb9jxjk-mvfst-2026.07.27.00 \
  /nix/store/2bfnv0bdz8ivvw53n5riwhqp36jq1nkv-fizz-2026.07.27.00-dev \
  /nix/store/g5cyy4dd42ld3aqk5cch8g6y5kn369v6-wdt-1.27.1612021-unstable-2026-10-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/psix72sldiaylfz4m2k1yyk4hqq6fh28-wangle-2026.07.27.00 \
  /nix/store/c62ishj5jikaqyxg18sgy00fhb704byr-fizz-2026.07.27.00-bin \
  /nix/store/d9bav2c8qnhc6y6rn4p7sl2gadc17jsg-mvfst-2026.07.27.00 \
  /nix/store/5rzl0gsasb6p62zny2v0f6xs5i2nq6wj-fizz-2026.07.27.00 \
  /nix/store/yw897q3jm44d7wxn47wczm9q9v2arczy-folly-2026.09.21.00 \
  /nix/store/j4xk18l6lvs0wjbrrwgfsnfggsm8bm3b-mvfst-2026.07.27.00-dev \
  /nix/store/cp3k6z4dw1z0d0wwc2lj25pcl4sk6xqq-wangle-2026.07.27.00-dev \
  /nix/store/ajzf187l7vk4b6c74bjdsrvl5gavwagl-folly-2026.09.21.00-dev \
  /nix/store/gd9iivc7rl5d64ac7qq7gj25ljpns8il-fizz-2026.07.27.00-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz164f1fs4pv5f9vsb0455gksqm2mxlh-wangle-2026.07.27.00-dev \
  /nix/store/hmyy4mjfnv4ffgpf12zky3gsb34asw4b-fizz-2026.07.27.00-bin \
  /nix/store/scj9s10kvr5ymqc5hzy3c7kw3pq35n3b-folly-2026.09.21.00 \
  /nix/store/calya56v340bwh5k0rx270cn2dizkcb9-mvfst-2026.07.27.00 \
  /nix/store/8slkr783d0av3pv3nsslji7laqggramz-folly-2026.09.21.00-dev \
  /nix/store/lx282xmxlz208mn9g9w42a9f54v1vmi6-mvfst-2026.07.27.00-dev \
  /nix/store/cvgs7wv9wybr9iq6v6wi0mms9r90lcjb-fizz-2026.07.27.00-dev \
  /nix/store/fpj7gqgf8l0v10mjk7pr56k81mnmcjbq-fizz-2026.07.27.00 \
  /nix/store/vh0nvmxvfw17lsh7pz85pscs9z08dcxh-wangle-2026.07.27.00
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- wangle
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

  :white_check_mark: 4 packages built:

- fizz
- folly
- mvfst
- wdt

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

  :white_check_mark: 4 packages built:

- fizz
- folly
- mvfst
- wangle

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 4 packages built:

- fizz
- folly
- mvfst
- wangle
