From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.36.2 -> 1.36.3
Date: Wed, 18 Nov 2026 19:29:00 +0000
Message-ID: <589954.c6989244367@nixpkgs.nixlore.dev>
In-Reply-To: <589954@nixpkgs.nixlore.dev>
References: <589954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589954#issuecomment-6989244367
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589954`
Commit: [`597b1e17136e7a8d489cbc39c5b765e0f37f4d2d`](https://github.com/NixOS/nixpkgs/commit/597b1e17136e7a8d489cbc39c5b765e0f37f4d2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/597b1e17136e7a8d489cbc39c5b765e0f37f4d2d..pull/589954/head))
Merge: [`8e379fb63d1d29040c8b44bcd3ba7182f54e77a5`](https://github.com/NixOS/nixpkgs/commit/8e379fb63d1d29040c8b44bcd3ba7182f54e77a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44376461006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57f9m5ijag95ddzs7rd6dkr826cb7pwx-kops-1.36.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fv6ydl0h5xv5alwfwm6yr9qyd4jm4x06-kops-1.36.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx2dmdkb1z90q8gr1l5lixlqw85i6p6k-kops-1.36.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kops (kops_1_36)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kops (kops_1_36)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kops (kops_1_36)
