From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.15.4 -> 1.16.1
Date: Fri, 23 Oct 2026 22:44:20 +0000
Message-ID: <576090.c6376213372@nixpkgs.nixlore.dev>
In-Reply-To: <576090@nixpkgs.nixlore.dev>
References: <576090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576090#issuecomment-6376213372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576090`
Commit: [`b3bfd1ceea250e426a6a6feda1cbbe0b45c385e4`](https://github.com/NixOS/nixpkgs/commit/b3bfd1ceea250e426a6a6feda1cbbe0b45c385e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3bfd1ceea250e426a6a6feda1cbbe0b45c385e4..pull/576090/head))
Merge: [`524d76a6d60020a076a9725ea4571cb32b7ec9bb`](https://github.com/NixOS/nixpkgs/commit/524d76a6d60020a076a9725ea4571cb32b7ec9bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40034084037/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83sx834ldsn40lbm67d7i8s8avpp1i8i-packer-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/raqviqnivwnzidzvbi539qxlhygk4n8n-packer-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0a7m8gag83mgxyya13mkkybzvj5isxv-packer-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- packer
