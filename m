From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2026-09-24 -> 2.0.0-unstable-2026-10-07
Date: Wed, 21 Oct 2026 03:33:51 +0000
Message-ID: <571659.c6307368925@nixpkgs.nixlore.dev>
In-Reply-To: <571659@nixpkgs.nixlore.dev>
References: <571659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571659#issuecomment-6307368925
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571659`
Commit: [`33505a71acf9ae8510724affe8bdc06c76ace051`](https://github.com/NixOS/nixpkgs/commit/33505a71acf9ae8510724affe8bdc06c76ace051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33505a71acf9ae8510724affe8bdc06c76ace051..pull/571659/head))
Merge: [`dafa870d24fa22daea6c6f99142325ee9281c6bb`](https://github.com/NixOS/nixpkgs/commit/dafa870d24fa22daea6c6f99142325ee9281c6bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39527320207/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9hh7as0i00wjbrlzbp72mc9705jm2vxg-sioyek-2.0.0-unstable-2026-10-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rrr6gk80k7d2bc6zmsnzk7k5mjcp4p7-sioyek-2.0.0-unstable-2026-10-07
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xzly7v411c9vdh8wd7d28rz2q41aj6ix-sioyek-2.0.0-unstable-2026-10-07
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sioyek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sioyek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sioyek
