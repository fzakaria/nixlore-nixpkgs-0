From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.18.12 -> 0.18.18
Date: Fri, 30 Oct 2026 19:40:03 +0000
Message-ID: <560053.c6531950245@nixpkgs.nixlore.dev>
In-Reply-To: <560053@nixpkgs.nixlore.dev>
References: <560053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560053#issuecomment-6531950245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560053`
Commit: [`2f519fb81f3d6a28ad5f3a75d3aa0f6d964ad697`](https://github.com/NixOS/nixpkgs/commit/2f519fb81f3d6a28ad5f3a75d3aa0f6d964ad697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f519fb81f3d6a28ad5f3a75d3aa0f6d964ad697..pull/560053/head))
Merge: [`2e32f3748b83d821d930563176a7803754b2881f`](https://github.com/NixOS/nixpkgs/commit/2e32f3748b83d821d930563176a7803754b2881f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41116257836/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6ckg2mfs71jbzza914y7ia5cn6pa5ir-faas-cli-0.18.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8flm9pmna5g730fp2f18yihl908p3688-faas-cli-0.18.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qy8w5pyyp8km7v8lqkcz9n73l62kd0j6-faas-cli-0.18.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- faas-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- faas-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- faas-cli
