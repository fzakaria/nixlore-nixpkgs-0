From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katex: 0.19.0 -> 0.19.1
Date: Fri, 30 Oct 2026 06:25:03 +0000
Message-ID: <580379.c6516457582@nixpkgs.nixlore.dev>
In-Reply-To: <580379@nixpkgs.nixlore.dev>
References: <580379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580379#issuecomment-6516457582
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580379`
Commit: [`926ea53d9271eb51a02c9d5c7ce45d600bf3cf39`](https://github.com/NixOS/nixpkgs/commit/926ea53d9271eb51a02c9d5c7ce45d600bf3cf39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/926ea53d9271eb51a02c9d5c7ce45d600bf3cf39..pull/580379/head))
Merge: [`de06e5ab5478e2211d9ec59c30fb317e5067791e`](https://github.com/NixOS/nixpkgs/commit/de06e5ab5478e2211d9ec59c30fb317e5067791e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012608353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aq3xcnw47c30dy57kylzyfr2kjsgm35w-katex-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjfjm6sx09lv3yfycx69nsbmb8n21v1m-katex-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hza1r39bq51bm648r7pk5rf42kcksxkk-katex-0.19.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  :white_check_mark: 1 package built:

- katex

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- tests.writers.simple.js
- tests.writers.bin.js

  :white_check_mark: 1 package built:

- katex

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- tests.writers.bin.js
- tests.writers.simple.js

  :white_check_mark: 1 package built:

- katex
