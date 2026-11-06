From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gretl: 2026b -> 2026d
Date: Fri, 06 Nov 2026 05:49:03 +0000
Message-ID: <573439.c6677998669@nixpkgs.nixlore.dev>
In-Reply-To: <573439@nixpkgs.nixlore.dev>
References: <573439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573439#issuecomment-6677998669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 573439`
Commit: [`53e082299d4daa444f27a152b816d40fe3491e1b`](https://github.com/NixOS/nixpkgs/commit/53e082299d4daa444f27a152b816d40fe3491e1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53e082299d4daa444f27a152b816d40fe3491e1b..pull/573439/head))
Merge: [`0a947e6c67ef038de916f8e791aaf8dd1e1d7272`](https://github.com/NixOS/nixpkgs/commit/0a947e6c67ef038de916f8e791aaf8dd1e1d7272)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42169988802/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wilp78d731gz6y6arga44az32dx9dcqz-gretl-2026d
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbx4hfyyxnzv3bbdjmd3b3k40rg0j1h8-gretl-2026d
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cn1f05kwn3l255j5frr15nw9zmjmn65-gretl-2026d
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gretl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gretl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gretl
