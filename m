From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: 2.9.1 -> 2.9.4
Date: Mon, 26 Oct 2026 21:29:27 +0000
Message-ID: <555571.c6427788396@nixpkgs.nixlore.dev>
In-Reply-To: <555571@nixpkgs.nixlore.dev>
References: <555571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555571#issuecomment-6427788396
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555571`
Commit: [`019b67eb7f5cc7cb6e624e14f3881bdcc07cdb93`](https://github.com/NixOS/nixpkgs/commit/019b67eb7f5cc7cb6e624e14f3881bdcc07cdb93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/019b67eb7f5cc7cb6e624e14f3881bdcc07cdb93..pull/555571/head))
Merge: [`281c7dd79eb6d4adcd453aeb84312a01d04ad27c`](https://github.com/NixOS/nixpkgs/commit/281c7dd79eb6d4adcd453aeb84312a01d04ad27c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404123033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slaf9r8blmn2by2hdml864qhwk95wyf3-mysqltuner-2.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yd3b0fik3f9a1j1csyx4xb503p6r1q1m-mysqltuner-2.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/401pkwcwcdk62b84dx700i631yr5sg8g-mysqltuner-2.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mysqltuner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mysqltuner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mysqltuner
