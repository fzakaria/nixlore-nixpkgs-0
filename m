From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.63.0 -> 0.64.0
Date: Sun, 25 Oct 2026 11:12:49 +0000
Message-ID: <575941.c6396912900@nixpkgs.nixlore.dev>
In-Reply-To: <575941@nixpkgs.nixlore.dev>
References: <575941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575941#issuecomment-6396912900
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575941`
Commit: [`827a374aa4e97c51908da544061dd5b6de9b6a4c`](https://github.com/NixOS/nixpkgs/commit/827a374aa4e97c51908da544061dd5b6de9b6a4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/827a374aa4e97c51908da544061dd5b6de9b6a4c..pull/575941/head))
Merge: [`6aeed146e98b7418c1d0ca590e9a37cc1f210f04`](https://github.com/NixOS/nixpkgs/commit/6aeed146e98b7418c1d0ca590e9a37cc1f210f04)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40186799634/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdjfzbhw87czjw6arnwpmcrkyq7l91kk-gemini-cli-bin-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vw6wlvklrs5d1ym8zvvpgi1z0mvfrpz-gemini-cli-bin-0.64.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7sp6w6q5akzrz1vwkmqw67d5l19796fh-gemini-cli-bin-0.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gemini-cli-bin
