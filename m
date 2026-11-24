From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.32.6 -> 1.33.1
Date: Tue, 24 Nov 2026 21:48:49 +0000
Message-ID: <592473.c7145421874@nixpkgs.nixlore.dev>
In-Reply-To: <592473@nixpkgs.nixlore.dev>
References: <592473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592473#issuecomment-7145421874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592473`
Commit: [`9561dc825db0f61e2ecb10291b266420babde1e5`](https://github.com/NixOS/nixpkgs/commit/9561dc825db0f61e2ecb10291b266420babde1e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9561dc825db0f61e2ecb10291b266420babde1e5..pull/592473/head))
Merge: [`8e09cdc468df27dca07d7e03744da00d9cc58790`](https://github.com/NixOS/nixpkgs/commit/8e09cdc468df27dca07d7e03744da00d9cc58790)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45492632548/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b31d818m2x7941apq647268dbafhgwdc-bootdev-cli-1.33.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41l7zf2j7c53zckvanyxr1rjbdajv3xl-bootdev-cli-1.33.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klkh1qbizzyp8fbsh6cv8qw64kz4k744-bootdev-cli-1.33.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bootdev-cli
