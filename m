From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolint: 0.58.0 -> 0.59.1
Date: Thu, 26 Nov 2026 03:00:07 +0000
Message-ID: <593049.c7181306475@nixpkgs.nixlore.dev>
In-Reply-To: <593049@nixpkgs.nixlore.dev>
References: <593049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593049#issuecomment-7181306475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593049`
Commit: [`dfdb80346036c5797e91170abc601f6b39d798ee`](https://github.com/NixOS/nixpkgs/commit/dfdb80346036c5797e91170abc601f6b39d798ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfdb80346036c5797e91170abc601f6b39d798ee..pull/593049/head))
Merge: [`639cc96f81782204e38f79a3b73a62304118908e`](https://github.com/NixOS/nixpkgs/commit/639cc96f81782204e38f79a3b73a62304118908e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45744507174/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11x666l1dwxdxnqphsaxj3i08iyq3zxw-protolint-0.59.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bljd9b2iwq2mhzrn71dfppcwrn94j9v-protolint-0.59.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68w6qi537d3545wh3m1qqm6a0rlghiss-protolint-0.59.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protolint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protolint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protolint
