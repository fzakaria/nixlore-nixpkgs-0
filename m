From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trailbase: 0.32.2 -> 0.33.22
Date: Thu, 22 Oct 2026 00:19:06 +0000
Message-ID: <567264.c6329543216@nixpkgs.nixlore.dev>
In-Reply-To: <567264@nixpkgs.nixlore.dev>
References: <567264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567264#issuecomment-6329543216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567264`
Commit: [`4996bf47f83287b4bece86f49858a488c02eca23`](https://github.com/NixOS/nixpkgs/commit/4996bf47f83287b4bece86f49858a488c02eca23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4996bf47f83287b4bece86f49858a488c02eca23..pull/567264/head))
Merge: [`4e55b0f44fc6ca423427371a07efcb088e327e44`](https://github.com/NixOS/nixpkgs/commit/4e55b0f44fc6ca423427371a07efcb088e327e44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39694405182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ikiz770406xh4n9gdc3kfxx6vl4vwzfa-trailbase-0.33.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ds90vfm1avfs3c0n8ldv6sl826p1nifi-trailbase-0.33.22
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.trailbase
- python313Packages.trailbase

  :white_check_mark: 1 package built:

- trailbase

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.trailbase
- python314Packages.trailbase

  :white_check_mark: 1 package built:

- trailbase

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase
