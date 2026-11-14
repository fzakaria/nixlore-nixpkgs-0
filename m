From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: 3.37.1 -> 3.39.1
Date: Sat, 14 Nov 2026 23:35:43 +0000
Message-ID: <588275.c6885979457@nixpkgs.nixlore.dev>
In-Reply-To: <588275@nixpkgs.nixlore.dev>
References: <588275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588275#issuecomment-6885979457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588275`
Commit: [`ee5e11247a4921bd2ee39a3a93ba89e30e2fa744`](https://github.com/NixOS/nixpkgs/commit/ee5e11247a4921bd2ee39a3a93ba89e30e2fa744) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee5e11247a4921bd2ee39a3a93ba89e30e2fa744..pull/588275/head))
Merge: [`cba4a4113ed87ef41d5c12b17e214c0bc8247546`](https://github.com/NixOS/nixpkgs/commit/cba4a4113ed87ef41d5c12b17e214c0bc8247546)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43652577952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ak9r9zkwf6hb35mddjapyzncpfxz79g0-avbroot-3.39.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxv1nakx9k5npyck1hbc8x495ab97lw0-avbroot-3.39.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6n5izbbapwpaj197ccw560nnvz6xri0-avbroot-3.39.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avbroot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avbroot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avbroot
