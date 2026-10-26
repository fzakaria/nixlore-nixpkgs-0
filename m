From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-cdk-cli: 2.1142.0 -> 2.1146.1
Date: Mon, 26 Oct 2026 21:33:35 +0000
Message-ID: <569687.c6427866916@nixpkgs.nixlore.dev>
In-Reply-To: <569687@nixpkgs.nixlore.dev>
References: <569687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569687#issuecomment-6427866916
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 569687`
Commit: [`ce0ec93f4f9bf2e347950db974e145f5dd9b1dff`](https://github.com/NixOS/nixpkgs/commit/ce0ec93f4f9bf2e347950db974e145f5dd9b1dff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce0ec93f4f9bf2e347950db974e145f5dd9b1dff..pull/569687/head))
Merge: [`151a2d785ea15d1e70162f2f6131edd8967c699d`](https://github.com/NixOS/nixpkgs/commit/151a2d785ea15d1e70162f2f6131edd8967c699d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404560019/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g54fagx6ga7kr4zrps38kfrzxfb5ivyc-aws-cdk-cli-2.1146.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m9h41xym28pk0d6q4v82p78p3kcnj62-aws-cdk-cli-2.1146.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-cdk-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-cdk-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- aws-cdk-cli
