From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unftp: 0.16.0 -> 0.17.0
Date: Thu, 26 Nov 2026 03:23:28 +0000
Message-ID: <592980.c7181677038@nixpkgs.nixlore.dev>
In-Reply-To: <592980@nixpkgs.nixlore.dev>
References: <592980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592980#issuecomment-7181677038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592980`
Commit: [`d9827db96690dddd1e0ec61b4fc595627b6575aa`](https://github.com/NixOS/nixpkgs/commit/d9827db96690dddd1e0ec61b4fc595627b6575aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9827db96690dddd1e0ec61b4fc595627b6575aa..pull/592980/head))
Merge: [`bc3bdb558f2de1ac801d59e128b8ab795a2c2cd3`](https://github.com/NixOS/nixpkgs/commit/bc3bdb558f2de1ac801d59e128b8ab795a2c2cd3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45747451422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xjkgk487i4b4z40m38khdln2zby64vf4-unftp-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2hpr5zlmzdka0325jsij61zj0y7kki7-unftp-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2r521cg7zzgmwxji74ffn9mvx5yfg6g-unftp-0.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unftp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unftp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unftp
