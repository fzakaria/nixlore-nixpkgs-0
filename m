From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.76.1 -> 4.77.1
Date: Mon, 16 Nov 2026 22:34:08 +0000
Message-ID: <589010.c6931420012@nixpkgs.nixlore.dev>
In-Reply-To: <589010@nixpkgs.nixlore.dev>
References: <589010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589010#issuecomment-6931420012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589010`
Commit: [`adc22aac616fd555e2ca7d76969495f469fe6bf2`](https://github.com/NixOS/nixpkgs/commit/adc22aac616fd555e2ca7d76969495f469fe6bf2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/adc22aac616fd555e2ca7d76969495f469fe6bf2..pull/589010/head))
Merge: [`e7c017138738893da78ebeff0d436cdee51bdd84`](https://github.com/NixOS/nixpkgs/commit/e7c017138738893da78ebeff0d436cdee51bdd84)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43969421774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbm42ld06jr2m62qbmq6mxfyianvy1k4-gitlab-ci-local-4.77.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12r5fvdz0cqy9r34y89v9vkjkkn639gc-gitlab-ci-local-4.77.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-ci-local
