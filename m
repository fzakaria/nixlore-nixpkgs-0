From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonraker: 0.10.0 -> 0.11.0
Date: Fri, 23 Oct 2026 02:55:42 +0000
Message-ID: <559011.c6356269084@nixpkgs.nixlore.dev>
In-Reply-To: <559011@nixpkgs.nixlore.dev>
References: <559011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559011#issuecomment-6356269084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559011`
Commit: [`fa7ff883bdb7a1849ea10919c99d7dcf60cc5905`](https://github.com/NixOS/nixpkgs/commit/fa7ff883bdb7a1849ea10919c99d7dcf60cc5905) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa7ff883bdb7a1849ea10919c99d7dcf60cc5905..pull/559011/head))
Merge: [`957464d8e4102d70fc96dcb4b1358b39634bddca`](https://github.com/NixOS/nixpkgs/commit/957464d8e4102d70fc96dcb4b1358b39634bddca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39891150756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkn6lfi421jx00hiwifjmqbd5cvq8v1f-moonraker-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9azc8fxfcw4h9vcwypaiwxik0pgs9r8d-moonraker-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1lcizxbcxp8nml97a05dxz03znsi0dbk-moonraker-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moonraker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moonraker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- moonraker
