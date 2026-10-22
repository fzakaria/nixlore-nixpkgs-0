From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 5.5.1 -> 5.6.0
Date: Thu, 22 Oct 2026 06:24:08 +0000
Message-ID: <572080.c6334261688@nixpkgs.nixlore.dev>
In-Reply-To: <572080@nixpkgs.nixlore.dev>
References: <572080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572080#issuecomment-6334261688
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572080`
Commit: [`ea40e6e9572f157a806c577d7f445680ac105b31`](https://github.com/NixOS/nixpkgs/commit/ea40e6e9572f157a806c577d7f445680ac105b31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea40e6e9572f157a806c577d7f445680ac105b31..pull/572080/head))
Merge: [`9b0f3e3d9571b302d9245428c0f39c68e3290227`](https://github.com/NixOS/nixpkgs/commit/9b0f3e3d9571b302d9245428c0f39c68e3290227)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39488453559/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y28c5fc9c3ds5nmb3nksic7dml9mrhb8-lego-5.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcsyxs9sx98kz2xcl6z61yfqa3v5b7b7-lego-5.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3j4i8wjv7xn3gkv61f82nrds9jlxr7d-lego-5.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lego
