From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 262 -> 268
Date: Mon, 19 Oct 2026 10:51:56 +0000
Message-ID: <575798.c6265513487@nixpkgs.nixlore.dev>
In-Reply-To: <575798@nixpkgs.nixlore.dev>
References: <575798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575798#issuecomment-6265513487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575798`
Commit: [`dacdbbb580f9966b17219292a100501e1f0d6874`](https://github.com/NixOS/nixpkgs/commit/dacdbbb580f9966b17219292a100501e1f0d6874) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dacdbbb580f9966b17219292a100501e1f0d6874..pull/575798/head))
Merge: [`c1b13e96420db2b33b9aca96a1453fa61a19a42d`](https://github.com/NixOS/nixpkgs/commit/c1b13e96420db2b33b9aca96a1453fa61a19a42d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39238247409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cnf0g1dqcgjs63v4w7b97am3mqlgxxkp-llama-swap-265 \
  /nix/store/di04m28jidxicq43jcb3nawr141qvapa-llama-swap-265-vllm_wrapper \
  /nix/store/xihlax3dgjvkw3rzq4zcw80plg568l9p-llama-swap-265-wol \
  /nix/store/ib6gvrd945xqzcy14dzxc1sa5z0lx2wz-llama-swap-265-kubeswap \
  /nix/store/adxxm2vnsi8326iqqrw9vr91y90h3kkr-llama-swap-265-vllm_wrapper \
  /nix/store/fx62afpfb3b2sp93msdrp17j28ljm4id-llama-swap-265 \
  /nix/store/kqgp7rdpl3n4s6r7xj9b43y16cm7wsxh-llama-swap-265-kubeswap \
  /nix/store/3d28npgaqpzvszmhghn3ks9hvd1b1hiq-llama-swap-265-utils \
  /nix/store/p3fbklddyn35hbnjg0xv27mn3z4abk24-llama-swap-265-utils \
  /nix/store/ymyx6q3ln88fpm6sgab95rm14qdqrd4d-llama-swap-265-wol
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mk8jiwd99i799zqgy5n1k7l8l70yqgzn-llama-swap-265-utils \
  /nix/store/1k5k0077r61n3lbk7c0rwy24fc56924k-llama-swap-265 \
  /nix/store/9lnak46nmqp4hkz1p45nisdd0jhn3g48-llama-swap-265-wol \
  /nix/store/mpnx0hxzc5qlar8h9hxswacp803fg8yc-llama-swap-265-kubeswap \
  /nix/store/r7hq56byjrigm3j2pwa7hi45j1q2pwkp-llama-swap-265-vllm_wrapper
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5kdiqr472xchk2bwx28anm8kf0q81j7-llama-swap-265-utils \
  /nix/store/fcvvrb5qgyvsplbalawyg5vvnqxr0k06-llama-swap-265 \
  /nix/store/qd3xg95815msld6s1x8rwi6dxkm3ik5z-llama-swap-265-wol \
  /nix/store/bgnys8j83a551gwfrxh2dwi6d9sxrh4v-llama-swap-265-vllm_wrapper \
  /nix/store/lsyjmxzl3gs4n4ya8725qh01vp1avj4g-llama-swap-265-kubeswap
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- llama-swap-minimal
- llama-swap

---
### `aarch64-linux`

  :x: 1 package failed to build:

- llama-swap

  :white_check_mark: 1 package built:

- llama-swap-minimal

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- llama-swap-minimal

  :white_check_mark: 1 package built:

- llama-swap
