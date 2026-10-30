From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: 0.2.3 -> 0.2.4
Date: Fri, 30 Oct 2026 06:31:28 +0000
Message-ID: <580377.c6516545386@nixpkgs.nixlore.dev>
In-Reply-To: <580377@nixpkgs.nixlore.dev>
References: <580377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580377#issuecomment-6516545386
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580377`
Commit: [`0a00a49da370959c52e855ce0929b1887ea509a0`](https://github.com/NixOS/nixpkgs/commit/0a00a49da370959c52e855ce0929b1887ea509a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a00a49da370959c52e855ce0929b1887ea509a0..pull/580377/head))
Merge: [`f7940955a27bdb1d7c055980d862e3b18620e922`](https://github.com/NixOS/nixpkgs/commit/f7940955a27bdb1d7c055980d862e3b18620e922)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013573984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xn6ab68791kmpqmahipnschlw20dpaz-terraform-backend-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gngxxigcjqwdhqhgx655gg64grmcjkd6-terraform-backend-0.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63977hhf2i81kr7sa4x0wywwiiwqpiy3-terraform-backend-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-backend

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-backend

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-backend
