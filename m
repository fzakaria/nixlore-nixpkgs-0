From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.12.0 -> 1.13.0
Date: Wed, 18 Nov 2026 23:02:43 +0000
Message-ID: <589466.c6994193866@nixpkgs.nixlore.dev>
In-Reply-To: <589466@nixpkgs.nixlore.dev>
References: <589466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589466#issuecomment-6994193866
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589466`
Commit: [`3e44973093d97b1bb7e45b6c7cc92b664b96f104`](https://github.com/NixOS/nixpkgs/commit/3e44973093d97b1bb7e45b6c7cc92b664b96f104) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e44973093d97b1bb7e45b6c7cc92b664b96f104..pull/589466/head))
Merge: [`d4ad1a0c8a203466858402db488a15c09ba6def5`](https://github.com/NixOS/nixpkgs/commit/d4ad1a0c8a203466858402db488a15c09ba6def5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44405133418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3py0l4f0y3s0rwdvjzxkmfp38h1yakv-mystmd-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kaahlx0lys7dl75nbswgha952l5xpx30-mystmd-1.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hyxj5vp267y27k7gj0srnsk3dfwjvx5c-mystmd-1.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mystmd
