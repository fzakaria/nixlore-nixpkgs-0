From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routedns: 0.1.237 -> 1.0.1
Date: Fri, 23 Oct 2026 03:12:05 +0000
Message-ID: <558904.c6356471661@nixpkgs.nixlore.dev>
In-Reply-To: <558904@nixpkgs.nixlore.dev>
References: <558904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558904#issuecomment-6356471661
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558904`
Commit: [`92b3f3c8083440f9904a620e69a98a229dda66e7`](https://github.com/NixOS/nixpkgs/commit/92b3f3c8083440f9904a620e69a98a229dda66e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92b3f3c8083440f9904a620e69a98a229dda66e7..pull/558904/head))
Merge: [`acca1b97787c0e505877189a98062fe38c0d8b62`](https://github.com/NixOS/nixpkgs/commit/acca1b97787c0e505877189a98062fe38c0d8b62)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892892487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4r8jnv3c3mxrhlzwc2np30b5537a1pz-routedns-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w77s8rc8clakvilrdc24qndx5ka4hmn0-routedns-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- routedns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- routedns

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- routedns
