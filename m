From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unordered_dense: 4.11.0 -> 5.3.3
Date: Thu, 22 Oct 2026 17:29:21 +0000
Message-ID: <563436.c6347025323@nixpkgs.nixlore.dev>
In-Reply-To: <563436@nixpkgs.nixlore.dev>
References: <563436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563436#issuecomment-6347025323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563436`
Commit: [`155282636a2a06b538ebb1e99faf9a4716170982`](https://github.com/NixOS/nixpkgs/commit/155282636a2a06b538ebb1e99faf9a4716170982) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/155282636a2a06b538ebb1e99faf9a4716170982..pull/563436/head))
Merge: [`60bb06d7115dfdf2456e8b74ddc7d29f6da570ba`](https://github.com/NixOS/nixpkgs/commit/60bb06d7115dfdf2456e8b74ddc7d29f6da570ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39817208453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvdjv25chfxrcwnzs1vknv0psjp8ilh3-unordered_dense-5.3.2 \
  /nix/store/5af60n24lp1gvq9dkg623szfli24cnvc-eden-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7brbsy1mafw4j4257cpqzz3fpin3byp-eden-0.2.1 \
  /nix/store/ik8v89p0ddxa1zhlxk83y1hjp43xq648-unordered_dense-5.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mi90mzq3w3xbmfnnhbf656qcqv6bp3n3-unordered_dense-5.3.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- shader-slang
- kitty

  :white_check_mark: 2 packages built:

- unordered_dense
- eden

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- shader-slang
- kitty

  :white_check_mark: 2 packages built:

- unordered_dense
- eden

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- kitty
- shader-slang

  :white_check_mark: 1 package built:

- unordered_dense
