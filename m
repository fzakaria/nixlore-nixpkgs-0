From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: 2.16.1 -> 2.17.0
Date: Thu, 22 Oct 2026 02:20:01 +0000
Message-ID: <566502.c6331116121@nixpkgs.nixlore.dev>
In-Reply-To: <566502@nixpkgs.nixlore.dev>
References: <566502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566502#issuecomment-6331116121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566502`
Commit: [`47261ed47a0fcb61aeb7dcee506770cbd6d1eaa3`](https://github.com/NixOS/nixpkgs/commit/47261ed47a0fcb61aeb7dcee506770cbd6d1eaa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47261ed47a0fcb61aeb7dcee506770cbd6d1eaa3..pull/566502/head))
Merge: [`446f8c0d3881895074e9a6484523cf3e27c114d3`](https://github.com/NixOS/nixpkgs/commit/446f8c0d3881895074e9a6484523cf3e27c114d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39710362187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rl9q6qpszbcxc1s1fw1jnl8x2x6747ks-numcpp-2.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/528945j07x32hdcv7fvdn4fhbxbd69zf-numcpp-2.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29iwiv901jw1yl2wsza5annhch8arxga-numcpp-2.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- numcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- numcpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- numcpp
