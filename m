From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 2.34.0 -> 2.37.1
Date: Tue, 03 Nov 2026 05:20:44 +0000
Message-ID: <582412.c6596125924@nixpkgs.nixlore.dev>
In-Reply-To: <582412@nixpkgs.nixlore.dev>
References: <582412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582412#issuecomment-6596125924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582412`
Commit: [`61472d9e5171a2f6d036fd1d9e1433334f91a3e7`](https://github.com/NixOS/nixpkgs/commit/61472d9e5171a2f6d036fd1d9e1433334f91a3e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61472d9e5171a2f6d036fd1d9e1433334f91a3e7..pull/582412/head))
Merge: [`e208d2957773caa911effb73fbb9d634f52900cd`](https://github.com/NixOS/nixpkgs/commit/e208d2957773caa911effb73fbb9d634f52900cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582680950/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yicgzaiwlpl3rl58srfvc4xk4xdi7vi0-ntfy-sh-2.37.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fyzphjddqcji88k60yihy0kz5i194b72-ntfy-sh-2.37.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5c00ir8w2lj7cv76xyl7609xykwbbm8-ntfy-sh-2.37.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ntfy-sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ntfy-sh
