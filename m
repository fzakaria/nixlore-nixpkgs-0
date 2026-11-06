From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalpy: 25.2.4 -> 25.6.5
Date: Fri, 06 Nov 2026 07:20:39 +0000
Message-ID: <558326.c6679520138@nixpkgs.nixlore.dev>
In-Reply-To: <558326@nixpkgs.nixlore.dev>
References: <558326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558326#issuecomment-6679520138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 558326`
Commit: [`d9720246a844aa6a9cb6a8520d63f54324e5717c`](https://github.com/NixOS/nixpkgs/commit/d9720246a844aa6a9cb6a8520d63f54324e5717c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9720246a844aa6a9cb6a8520d63f54324e5717c..pull/558326/head))
Merge: [`89c89886d043e25a054a84414a74debdfff674ee`](https://github.com/NixOS/nixpkgs/commit/89c89886d043e25a054a84414a74debdfff674ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42179693084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/406p4h5nmxijalh5xr7k0j17xxa94r2y-graalpy-25.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57grsi2kqcf28ncfk4inz94v1zhmsj0d-graalpy-25.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wd88brgc0azhkqs9yqq3jdhkki8p0hf-graalpy-25.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- graalvmPackages.graalpy
