From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: 0.33.1 -> 0.35.0
Date: Tue, 03 Nov 2026 12:55:43 +0000
Message-ID: <570136.c6604350402@nixpkgs.nixlore.dev>
In-Reply-To: <570136@nixpkgs.nixlore.dev>
References: <570136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570136#issuecomment-6604350402
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570136`
Commit: [`45be6ce2ea26481f68a7ceeff09edc9ff2046020`](https://github.com/NixOS/nixpkgs/commit/45be6ce2ea26481f68a7ceeff09edc9ff2046020) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45be6ce2ea26481f68a7ceeff09edc9ff2046020..pull/570136/head))
Merge: [`948d7ad1b0e5f933027579939071bb70baa98df6`](https://github.com/NixOS/nixpkgs/commit/948d7ad1b0e5f933027579939071bb70baa98df6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41638143676/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmh9ialvhb0gfz4m9pb584j9q4y8n8b5-u-config-0.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wyjf54bqfjijmf1qya5ibj4bvfvc2ww-u-config-0.35.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kl3j5z48m2j2ainwzb93w9wpk22kxk3p-u-config-0.35.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- u-config

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- u-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- u-config
