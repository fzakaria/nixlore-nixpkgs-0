From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atproto-goat: 0.2.4 -> 0.2.9
Date: Thu, 12 Nov 2026 17:29:57 +0000
Message-ID: <587017.c6830984068@nixpkgs.nixlore.dev>
In-Reply-To: <587017@nixpkgs.nixlore.dev>
References: <587017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587017#issuecomment-6830984068
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587017`
Commit: [`8445a131d22908d1a1f1712e9053edafd622a536`](https://github.com/NixOS/nixpkgs/commit/8445a131d22908d1a1f1712e9053edafd622a536) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8445a131d22908d1a1f1712e9053edafd622a536..pull/587017/head))
Merge: [`cdefba7fa7237cea135caa923cb42ce2c219da4c`](https://github.com/NixOS/nixpkgs/commit/cdefba7fa7237cea135caa923cb42ce2c219da4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43256721137/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwpbsydps8bgn4ln8zfyb4kf34jz4kkc-atproto-goat-0.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7aawbpj6cvjfxfyb36xd6pfwvqiv5i6-atproto-goat-0.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atproto-goat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atproto-goat

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- atproto-goat
