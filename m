From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oapi-codegen: 2.8.0 -> 2.8.1
Date: Sun, 25 Oct 2026 09:27:51 +0000
Message-ID: <578135.c6395946148@nixpkgs.nixlore.dev>
In-Reply-To: <578135@nixpkgs.nixlore.dev>
References: <578135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578135#issuecomment-6395946148
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578135`
Commit: [`e046fc8571db42e70aa1d9bfc958e07498632beb`](https://github.com/NixOS/nixpkgs/commit/e046fc8571db42e70aa1d9bfc958e07498632beb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e046fc8571db42e70aa1d9bfc958e07498632beb..pull/578135/head))
Merge: [`66fe138a361411c8854385fd5a7fe59ae40f7c3c`](https://github.com/NixOS/nixpkgs/commit/66fe138a361411c8854385fd5a7fe59ae40f7c3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40180233412/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3nh381gn5kpypr5xx7y9klybymg0k5r-oapi-codegen-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q0386s1n36jf80f4ba1k2b561qd714ry-oapi-codegen-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/piqf8gkn14yanlayjwxk8c3hvfpmapd7-oapi-codegen-2.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oapi-codegen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oapi-codegen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oapi-codegen
