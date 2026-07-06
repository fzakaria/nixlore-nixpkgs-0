From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 365 -> 366
Date: Mon, 06 Jul 2026 02:10:05 +0000
Message-ID: <538722.c4888525399@nixpkgs.nixlore.dev>
In-Reply-To: <538722@nixpkgs.nixlore.dev>
References: <538722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538722#issuecomment-4888525399
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538722`
Commit: [`fe64951affa1c4f228611cb6b9d670311a8f0725`](https://github.com/NixOS/nixpkgs/commit/fe64951affa1c4f228611cb6b9d670311a8f0725) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe64951affa1c4f228611cb6b9d670311a8f0725..pull/538722/head))
Merge: [`9be6ee4cfb59fbd2a654df0f95416d72c9ebd0ea`](https://github.com/NixOS/nixpkgs/commit/9be6ee4cfb59fbd2a654df0f95416d72c9ebd0ea)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/28763246010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bqxdkvylr90d3azifj2i0i3nhnn7avz4-gogh-366
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gfxk8isyckb9bfz1hy8a3fnl8f784sc-gogh-366
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djjpmdxhamj20ll62d9ij5l80ipx722b-gogh-366
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- gogh
