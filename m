From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-modules: 0.27.0 -> 0.28.0
Date: Mon, 19 Oct 2026 10:32:22 +0000
Message-ID: <575811.c6265183101@nixpkgs.nixlore.dev>
In-Reply-To: <575811@nixpkgs.nixlore.dev>
References: <575811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575811#issuecomment-6265183101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575811`
Commit: [`97418018b1412329b51ff61d8137feca88c63a89`](https://github.com/NixOS/nixpkgs/commit/97418018b1412329b51ff61d8137feca88c63a89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97418018b1412329b51ff61d8137feca88c63a89..pull/575811/head))
Merge: [`cd21c40f8b08acbe24deadc6a1a3c82c5ace2af3`](https://github.com/NixOS/nixpkgs/commit/cd21c40f8b08acbe24deadc6a1a3c82c5ace2af3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39235189399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbby28gjgj5l660isp6l3kwq5swqkw2z-cargo-modules-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0m67mxzh96nlm14mlp0hw67g68k71ny-cargo-modules-0.28.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ds9jrrvbf0jixpr2m7dzkinyd0wj6hil-cargo-modules-0.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-modules

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-modules

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-modules
