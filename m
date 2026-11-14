From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlcore: 0.0.4 -> 0.1.1
Date: Sat, 14 Nov 2026 09:00:17 +0000
Message-ID: <587641.c6874892288@nixpkgs.nixlore.dev>
In-Reply-To: <587641@nixpkgs.nixlore.dev>
References: <587641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587641#issuecomment-6874892288
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587641`
Commit: [`bb52fdffdeb39bd238457ad5cd537661ff9f7dc8`](https://github.com/NixOS/nixpkgs/commit/bb52fdffdeb39bd238457ad5cd537661ff9f7dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb52fdffdeb39bd238457ad5cd537661ff9f7dc8..pull/587641/head))
Merge: [`b8f1c86cc802a94f10d72bcde2a2fa38cef878af`](https://github.com/NixOS/nixpkgs/commit/b8f1c86cc802a94f10d72bcde2a2fa38cef878af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578019909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhmgapxwpya05valrgqc5lz0a8d5b1xm-python3.13-yamlcore-0.1.1 \
  /nix/store/rhhj86w2bg305g7czkrgnz4ggf1977p6-python3.14-yamlcore-0.1.1 \
  /nix/store/pwyxh2nnqv360gqvq22wr53nll22vb02-python3.14-yamlcore-0.1.1-dist \
  /nix/store/595ji3xjpxfzhwvm3m6k2y6dvm0x268z-python3.13-yamlcore-0.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4lpsiizw33xn9kbx1kxgv590qj41zk0-python3.13-yamlcore-0.1.1-dist \
  /nix/store/qbm0lq95nwrxh67jsv0g5hmhqxvqdzd0-python3.14-yamlcore-0.1.1 \
  /nix/store/zagmmakx2lg1mk1mn8ll566v326sdwaj-python3.14-yamlcore-0.1.1-dist \
  /nix/store/2zhy9mfvbvkz0m9a4jd224dmvhr3jx00-python3.13-yamlcore-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00j5hpk27yrblypybqy20hc9px6rxqly-python3.13-yamlcore-0.1.1-dist \
  /nix/store/3dxwqnmzcgds69f62vypa4wqgk8hzp7x-python3.14-yamlcore-0.1.1-dist \
  /nix/store/r2mj66pfsfsyqj86a91da8xv6p6bxxhx-python3.13-yamlcore-0.1.1 \
  /nix/store/n7g0wg6d35ll1iyjdinjk1nml49ylpwz-python3.14-yamlcore-0.1.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python313Packages.yamlcore
- python314Packages.yamlcore

---
### `aarch64-linux`

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python314Packages.yamlcore
- python313Packages.yamlcore

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- librelane

  :white_check_mark: 2 packages built:

- python313Packages.yamlcore
- python314Packages.yamlcore
