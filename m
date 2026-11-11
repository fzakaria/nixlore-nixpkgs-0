From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9router: 0.5.112 -> 0.5.116
Date: Wed, 11 Nov 2026 12:58:06 +0000
Message-ID: <585844.c6796449229@nixpkgs.nixlore.dev>
In-Reply-To: <585844@nixpkgs.nixlore.dev>
References: <585844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585844#issuecomment-6796449229
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585844`
Commit: [`723d4f2df13ea8c9f26855b8ce4d91c58c9f5b7b`](https://github.com/NixOS/nixpkgs/commit/723d4f2df13ea8c9f26855b8ce4d91c58c9f5b7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/723d4f2df13ea8c9f26855b8ce4d91c58c9f5b7b..pull/585844/head))
Merge: [`4367f8cc3c1623626ac2364327534e9a31502b96`](https://github.com/NixOS/nixpkgs/commit/4367f8cc3c1623626ac2364327534e9a31502b96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43022641380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7waa7ykb5q3xph8n8p9m4x85qlc1il9-9router-0.5.116
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycaz6c29ip2rv2wywv145f96g0iaxjzw-9router-0.5.116
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4ylkkklw63i5g87mr4ig1vp1lq46rl2-9router-0.5.116
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _9router

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- _9router

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _9router
