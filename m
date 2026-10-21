From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-full: 2.2.0 -> 2.3.0
Date: Wed, 21 Oct 2026 10:19:39 +0000
Message-ID: <569844.c6313604038@nixpkgs.nixlore.dev>
In-Reply-To: <569844@nixpkgs.nixlore.dev>
References: <569844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569844#issuecomment-6313604038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569844`
Commit: [`af842acd2ef6646856cdedf49d807c794b35ea97`](https://github.com/NixOS/nixpkgs/commit/af842acd2ef6646856cdedf49d807c794b35ea97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af842acd2ef6646856cdedf49d807c794b35ea97..pull/569844/head))
Merge: [`74f4740fbf0ba2471366e40785dd949e6ce89710`](https://github.com/NixOS/nixpkgs/commit/74f4740fbf0ba2471366e40785dd949e6ce89710)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39582427926/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qiqbw8bkhnsdfy913vdj0aaa315w6j08-colima-0.10.3 \
  /nix/store/6zhnyxsqa053m3a8adw8zxmh7fxx2ipl-lima-full-2.2.1 \
  /nix/store/ybg7b0k6k0yalf0kv2gpjk6y6wy406dk-lima-2.2.1 \
  /nix/store/8bjz7y9ycp614d5m6bq3nbjn0kpfg6dz-lima-additional-guestagents-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hagy1bifmqjzj530qys1nwmr83jbxxjv-lima-additional-guestagents-2.2.1 \
  /nix/store/32m4sp099msfyc5i6x3a6rq6vfxbcnf7-lima-2.2.1 \
  /nix/store/qamsfp6c60wi19kzrvs0br85kvmmhvv4-lima-full-2.2.1 \
  /nix/store/an1jws84fw797dlsvd2dsxy48n4xf46s-colima-0.10.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7kk1m13jn064an126fplz8za8b3c2nl-lima-additional-guestagents-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- lima-additional-guestagents
- lima
- lima-full
- colima

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- lima-additional-guestagents
- lima
- lima-full
- colima

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- colima
- lima
- lima-full

  :white_check_mark: 1 package built:

- lima-additional-guestagents
