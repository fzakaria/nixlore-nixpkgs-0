From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safeeyes: 2.2.3 -> 3.2.0
Date: Thu, 16 Oct 2025 21:10:03 +0000
Message-ID: <452727.c3412861146@nixpkgs.nixlore.dev>
In-Reply-To: <452727@nixpkgs.nixlore.dev>
References: <452727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452727#issuecomment-3412861146
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452727`
Commit: [`e9ad4e2885ddc21e1ec94478808a1be8e1bc76a5`](https://github.com/NixOS/nixpkgs/commit/e9ad4e2885ddc21e1ec94478808a1be8e1bc76a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9ad4e2885ddc21e1ec94478808a1be8e1bc76a5..pull/452727/head))
Merge: [`2527981b29eb94f51239b0b1121ef698727e5658`](https://github.com/NixOS/nixpkgs/commit/2527981b29eb94f51239b0b1121ef698727e5658)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18574570941

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452727-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xb7gsz9zr42mzydsprz9r9br0bqsrlrb-safeeyes-3.2.0 \
  /nix/store/fjbrq487zl0kjx0qkjn914lzk2z72ir1-safeeyes-3.2.0-dist \
  /nix/store/k49amvd0pk463c47m7szgwnahpmwimkl-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452727-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wiac78xqyc6scyyrys612gcbh7ggqaqk-safeeyes-3.2.0 \
  /nix/store/mgfrk9w9wmykb4m9vm90hlr0wwbla6v4-safeeyes-3.2.0-dist \
  /nix/store/90ip78visvs05ywx044xgg2h8azkrmnq-pkgs-lib-formats-tests
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452727-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls5h86q1rch86shh1wahxf1rd8rgbzvm-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452727-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mds30zkl0k9hm8yidwijvmhanimll4f6-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- safeeyes
- safeeyes.dist
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- safeeyes
- safeeyes.dist
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib
