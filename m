From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krelay: 0.2.0 -> 0.2.2
Date: Sat, 28 Nov 2026 12:25:12 +0000
Message-ID: <594525.c7239214473@nixpkgs.nixlore.dev>
In-Reply-To: <594525@nixpkgs.nixlore.dev>
References: <594525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594525#issuecomment-7239214473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594525`
Commit: [`5e8ced332048314d36a0e972b2659ab9be0d9e9c`](https://github.com/NixOS/nixpkgs/commit/5e8ced332048314d36a0e972b2659ab9be0d9e9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e8ced332048314d36a0e972b2659ab9be0d9e9c..pull/594525/head))
Merge: [`0cac063cb4d9d91fc80cb5a5defd7c27633fc7d8`](https://github.com/NixOS/nixpkgs/commit/0cac063cb4d9d91fc80cb5a5defd7c27633fc7d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143838303/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/js5hwbngc8i8qsv227knfpxyrdxsa7z1-krelay-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8c77nhlvh5p8d3gkx0x9rv6jxf5mbkh-krelay-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- krelay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- krelay

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- krelay
