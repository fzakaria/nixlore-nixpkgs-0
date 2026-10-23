From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnmic: 0.48.0 -> 0.50.0
Date: Fri, 23 Oct 2026 05:17:34 +0000
Message-ID: <565209.c6357985607@nixpkgs.nixlore.dev>
In-Reply-To: <565209@nixpkgs.nixlore.dev>
References: <565209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565209#issuecomment-6357985607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565209`
Commit: [`6b441d701dca2d3bfb950480d65ec958d5090cb1`](https://github.com/NixOS/nixpkgs/commit/6b441d701dca2d3bfb950480d65ec958d5090cb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b441d701dca2d3bfb950480d65ec958d5090cb1..pull/565209/head))
Merge: [`202dd380df111996499cee2d4383b4f9eea2ed42`](https://github.com/NixOS/nixpkgs/commit/202dd380df111996499cee2d4383b4f9eea2ed42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39904302198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4k258py7913c4v2shkcmxqvmlhf2j6kd-gnmic-0.49.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxc15mvmkkacxb10llymrdxcis0rx5pn-gnmic-0.49.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/728sr49r2pla3iq2ki9qdnbiiflh5s16-gnmic-0.49.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnmic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnmic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnmic
