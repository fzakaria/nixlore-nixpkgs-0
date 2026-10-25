From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] constructium: 2026-04-12 -> 2026-09-21
Date: Sun, 25 Oct 2026 15:37:10 +0000
Message-ID: <518288.c6399617068@nixpkgs.nixlore.dev>
In-Reply-To: <518288@nixpkgs.nixlore.dev>
References: <518288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518288#issuecomment-6399617068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518288`
Commit: [`d9550d537aab1c0c3263bfb62d7359bba9403e99`](https://github.com/NixOS/nixpkgs/commit/d9550d537aab1c0c3263bfb62d7359bba9403e99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9550d537aab1c0c3263bfb62d7359bba9403e99..pull/518288/head))
Merge: [`8da89a7bc95f8ccb251d76f88852537e4a23a93f`](https://github.com/NixOS/nixpkgs/commit/8da89a7bc95f8ccb251d76f88852537e4a23a93f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40207179535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0jvv8df8hiqnqcax6lqa44l21rl8q2gk-open-relay-fairfax-2026-09-21 \
  /nix/store/swcwddxrcj7af6vigld8sb5zgszq67ay-open-relay-kreative-square-2026-09-21 \
  /nix/store/10f0p35cw0zpdvzgvk1k8b3rj1cwamn4-open-relay-constructium-2026-09-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4m9gdwdzfrzm0svyv0ll3bw3zaqcqzg-open-relay-constructium-2026-09-21 \
  /nix/store/wjf54zg4bsxfyhr0650yw7jhfbycmv0j-open-relay-kreative-square-2026-09-21 \
  /nix/store/gjc0adj8yda252fpkzncy05597wqqjyk-open-relay-fairfax-2026-09-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ykib1janwn3fdr3qzb3pa4p9gpgljn1w-open-relay-fairfax-2026-09-21 \
  /nix/store/j1lxqz42k7xpxh4gb8ld82gg9v07m5dk-open-relay-constructium-2026-09-21 \
  /nix/store/myriwmnd9q1vpan1pbmpgpl3zxilrdix-open-relay-kreative-square-2026-09-21
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- fairfax-hd

  :white_check_mark: 3 packages built:

- constructium
- kreative-square
- fairfax

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fairfax-hd

  :white_check_mark: 3 packages built:

- constructium
- kreative-square
- fairfax

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fairfax-hd

  :white_check_mark: 3 packages built:

- constructium
- fairfax
- kreative-square
