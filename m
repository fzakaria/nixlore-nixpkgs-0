From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: 0.5.9 -> 0.7.0
Date: Wed, 21 Oct 2026 07:53:32 +0000
Message-ID: <570472.c6310954503@nixpkgs.nixlore.dev>
In-Reply-To: <570472@nixpkgs.nixlore.dev>
References: <570472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570472#issuecomment-6310954503
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570472`
Commit: [`d9cd3dc1681125d809668a163b7381ef32a7c541`](https://github.com/NixOS/nixpkgs/commit/d9cd3dc1681125d809668a163b7381ef32a7c541) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9cd3dc1681125d809668a163b7381ef32a7c541..pull/570472/head))
Merge: [`244487aba3e5ef01ce4196cbfd9402aad26a668d`](https://github.com/NixOS/nixpkgs/commit/244487aba3e5ef01ce4196cbfd9402aad26a668d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39564302902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjmavccb8pblmzrzs618vq8sc5sqagqm-lazysql-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa7vmv0dxf5hgvqrz9628a17kzc6ygf3-lazysql-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazysql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazysql

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lazysql
