From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.46.0 -> 3.0.0
Date: Sat, 07 Nov 2026 07:16:56 +0000
Message-ID: <584244.c6703818512@nixpkgs.nixlore.dev>
In-Reply-To: <584244@nixpkgs.nixlore.dev>
References: <584244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584244#issuecomment-6703818512
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584244`
Commit: [`f0d028ee27ae8228435f9e4e71c48ac38592b4e2`](https://github.com/NixOS/nixpkgs/commit/f0d028ee27ae8228435f9e4e71c48ac38592b4e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0d028ee27ae8228435f9e4e71c48ac38592b4e2..pull/584244/head))
Merge: [`e747bf43750fd7fd95cceef41506425bbab24dcd`](https://github.com/NixOS/nixpkgs/commit/e747bf43750fd7fd95cceef41506425bbab24dcd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349728603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ns4d2m26v5vpfwyrlrxwbkwip92ldyg-dua-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zayp0f1q40dn0lq8ndyjs1pls1yyydla-dua-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mcwpclqm7jmxy19pd2dw8v04hqifpbvf-dua-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
