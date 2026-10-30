From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.6.14 -> 2.6.19
Date: Fri, 30 Oct 2026 07:35:03 +0000
Message-ID: <580035.c6517471078@nixpkgs.nixlore.dev>
In-Reply-To: <580035@nixpkgs.nixlore.dev>
References: <580035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580035#issuecomment-6517471078
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580035`
Commit: [`b47784f2b65a7c4fdf02c3d4d1583345117f5141`](https://github.com/NixOS/nixpkgs/commit/b47784f2b65a7c4fdf02c3d4d1583345117f5141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b47784f2b65a7c4fdf02c3d4d1583345117f5141..pull/580035/head))
Merge: [`0853ac7e7500e271f587d547dcf14a90b6cccf82`](https://github.com/NixOS/nixpkgs/commit/0853ac7e7500e271f587d547dcf14a90b6cccf82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41020259524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bl811bqf6h6krplmzpynq70q8c2831h-wallabag-2.6.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6bjn7kx2cf32738w0f78gqpg8rrrm00r-wallabag-2.6.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s33ll44mz438h4wc4k5jz4w6fa09jk3-wallabag-2.6.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wallabag

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wallabag

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wallabag
