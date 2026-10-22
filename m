From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicy-parser-generator: 1.16.1 -> 1.17.1
Date: Thu, 22 Oct 2026 18:01:34 +0000
Message-ID: <563223.c6347666196@nixpkgs.nixlore.dev>
In-Reply-To: <563223@nixpkgs.nixlore.dev>
References: <563223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563223#issuecomment-6347666196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563223`
Commit: [`57aebe2cccb4beb9695e5f5306276c7a6737713b`](https://github.com/NixOS/nixpkgs/commit/57aebe2cccb4beb9695e5f5306276c7a6737713b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57aebe2cccb4beb9695e5f5306276c7a6737713b..pull/563223/head))
Merge: [`aae3d50c27112365883ff86289e9b50102fbc160`](https://github.com/NixOS/nixpkgs/commit/aae3d50c27112365883ff86289e9b50102fbc160)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39824449052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s15sp1g7g82m60dg2dfxy7b9v59milvr-spicy-1.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qq5bag9csvlbfp805cshgg9d3ngmsf8-spicy-1.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wbgfgwqb13jdc56s5rqkb4z83r8x1mr-spicy-1.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spicy-parser-generator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spicy-parser-generator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- spicy-parser-generator
