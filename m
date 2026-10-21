From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: 0.20250815.1 -> 0.20261004
Date: Wed, 21 Oct 2026 01:33:48 +0000
Message-ID: <571624.c6305808178@nixpkgs.nixlore.dev>
In-Reply-To: <571624@nixpkgs.nixlore.dev>
References: <571624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571624#issuecomment-6305808178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571624`
Commit: [`017335cb40eafb1a88f4ce6a3c8df9c9c19a0b89`](https://github.com/NixOS/nixpkgs/commit/017335cb40eafb1a88f4ce6a3c8df9c9c19a0b89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/017335cb40eafb1a88f4ce6a3c8df9c9c19a0b89..pull/571624/head))
Merge: [`226aa8e4f9fb4d69813b87a458526b3a5cda586a`](https://github.com/NixOS/nixpkgs/commit/226aa8e4f9fb4d69813b87a458526b3a5cda586a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39527455622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdm458klsz8bfznf050ba5d4zc0zp8cx-ccls-0.20261004
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wv3f9jnj3spl2r3gf36j3lc1j71mzk1v-ccls-0.20261004
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2439jcjkilkcqm6dlhn4glm98iq4ky9s-ccls-0.20261004
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ccls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ccls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ccls
