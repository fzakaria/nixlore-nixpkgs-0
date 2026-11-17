From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.11.3 -> 0.11.4
Date: Tue, 17 Nov 2026 06:19:36 +0000
Message-ID: <588505.c6940472165@nixpkgs.nixlore.dev>
In-Reply-To: <588505@nixpkgs.nixlore.dev>
References: <588505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588505#issuecomment-6940472165
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588505`
Commit: [`32231ad2c4dc286b7d0375d8bf7d1cc430f148ec`](https://github.com/NixOS/nixpkgs/commit/32231ad2c4dc286b7d0375d8bf7d1cc430f148ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32231ad2c4dc286b7d0375d8bf7d1cc430f148ec..pull/588505/head))
Merge: [`45063b56bdd12f6cded2f65a4957440be0ef85b6`](https://github.com/NixOS/nixpkgs/commit/45063b56bdd12f6cded2f65a4957440be0ef85b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44007456022/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xwkdflj32xiw57qms19k36b6329v173n-endless-sky-0.11.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc8blyaxic9lmp4dpwg9y3lqz5y64wll-endless-sky-0.11.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jp2d9f4pjgl7ylwr0qhq791vymg6qlf3-endless-sky-0.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- endless-sky

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- endless-sky

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- endless-sky
