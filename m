From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwal: 0.7.0 -> 0.8.2
Date: Mon, 30 Mar 2026 07:07:25 +0000
Message-ID: <504615.c4152760443@nixpkgs.nixlore.dev>
In-Reply-To: <504615@nixpkgs.nixlore.dev>
References: <504615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504615#issuecomment-4152760443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504615`
Commit: [`ef36169f1721b485af8c651964c9f401e0ccc2e3`](https://github.com/NixOS/nixpkgs/commit/ef36169f1721b485af8c651964c9f401e0ccc2e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef36169f1721b485af8c651964c9f401e0ccc2e3..pull/504615/head))
Merge: [`e813da09b78cb91b8d7e8d6d26b0b0f1594db742`](https://github.com/NixOS/nixpkgs/commit/e813da09b78cb91b8d7e8d6d26b0b0f1594db742)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23732150415

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504615-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93m23q63qkkfl68bvksnqp06qk6fngw2-cwal-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504615-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnsiqip8qxhxyn8s43yvax2jm14cbc34-cwal-0.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504615-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx82rng9slzh4f47q9qhhzzry0j7kza3-cwal-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504615-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccvzi4vmbzm0r372zbifg5mb19hlq76w-cwal-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cwal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cwal

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cwal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cwal
