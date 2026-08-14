From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 09:52:02 +0000
Message-ID: <551171.c5291955796@nixpkgs.nixlore.dev>
In-Reply-To: <551171@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#issuecomment-5291955796
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 551171`
Commit: [`186b5343dcc73cd498e2f1e3d372a3bc52e844d4`](https://github.com/NixOS/nixpkgs/commit/186b5343dcc73cd498e2f1e3d372a3bc52e844d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/186b5343dcc73cd498e2f1e3d372a3bc52e844d4..pull/551171/head))
Merge: [`6b02ac7b82b4e8039d3740929e628245c4f0cb20`](https://github.com/NixOS/nixpkgs/commit/6b02ac7b82b4e8039d3740929e628245c4f0cb20)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31789517318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0yf3nrdqdq2k3kfn0frwvs0viljn11f1-ouroboros-ai-0.51.1 \
  /nix/store/hi6ymxa8shb6wzban88qijlsfh9ipfar-ouroboros-ai-0.51.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfjzi2blc2c2xpag5w2qwhbdv8cmm8c7-ouroboros-ai-0.51.1-dist \
  /nix/store/y61gpi2bgi5l5nrwpnmdqrb5c70p8q31-ouroboros-ai-0.51.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrp7ynnm0pbhj7glbhynykh1c8vldsbi-ouroboros-ai-0.51.1-dist \
  /nix/store/wk3rlh9mzpcbz36afhrivd8dv4530qna-ouroboros-ai-0.51.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ouroboros-ai

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ouroboros-ai

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- ouroboros-ai
