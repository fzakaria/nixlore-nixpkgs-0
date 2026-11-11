From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chuck: 1.5.5.8 -> 1.5.5.9
Date: Wed, 11 Nov 2026 11:04:56 +0000
Message-ID: <586472.c6794125404@nixpkgs.nixlore.dev>
In-Reply-To: <586472@nixpkgs.nixlore.dev>
References: <586472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586472#issuecomment-6794125404
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586472`
Commit: [`5cb21888b30f2ec0dc5858cda6802989768726e0`](https://github.com/NixOS/nixpkgs/commit/5cb21888b30f2ec0dc5858cda6802989768726e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cb21888b30f2ec0dc5858cda6802989768726e0..pull/586472/head))
Merge: [`e48ba9194081535e87a9283dc2248abc54d9c62e`](https://github.com/NixOS/nixpkgs/commit/e48ba9194081535e87a9283dc2248abc54d9c62e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008268108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mq2lbwdrndi8qhby6b68gwl5i92591r4-chuck-1.5.5.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8myp1vcfi432nd989vxzcc370kgmfcng-chuck-1.5.5.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7h4dpkx6vh2qyi3r7d18i3kjn877k7q-chuck-1.5.5.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chuck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chuck

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chuck
