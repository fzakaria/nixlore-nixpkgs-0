From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.12.0 -> 10.13.0
Date: Fri, 23 Oct 2026 22:23:03 +0000
Message-ID: <577596.c6375918718@nixpkgs.nixlore.dev>
In-Reply-To: <577596@nixpkgs.nixlore.dev>
References: <577596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577596#issuecomment-6375918718
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577596`
Commit: [`fc7fa6a3c3e9831de70760068e13346562894ff6`](https://github.com/NixOS/nixpkgs/commit/fc7fa6a3c3e9831de70760068e13346562894ff6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc7fa6a3c3e9831de70760068e13346562894ff6..pull/577596/head))
Merge: [`363dbd00d27a2886e5148a6099dfcc9d6aa16f51`](https://github.com/NixOS/nixpkgs/commit/363dbd00d27a2886e5148a6099dfcc9d6aa16f51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032608434/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szqalj9crd93b42paw4xffxiwk7lfbgk-eslint-10.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wv8jqg0l1flidj8gr6zdlzk0c7khpa3w-eslint-10.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8iwh9rlx854s80haslhvr0gxrzbfzv3z-eslint-10.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint
