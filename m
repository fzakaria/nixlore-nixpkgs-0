From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhdm: 1.87 -> 1.95
Date: Mon, 16 Nov 2026 21:32:47 +0000
Message-ID: <589143.c6930028722@nixpkgs.nixlore.dev>
In-Reply-To: <589143@nixpkgs.nixlore.dev>
References: <589143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589143#issuecomment-6930028722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589143`
Commit: [`023bfb16debb513b2bffed53353db7790410c2aa`](https://github.com/NixOS/nixpkgs/commit/023bfb16debb513b2bffed53353db7790410c2aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/023bfb16debb513b2bffed53353db7790410c2aa..pull/589143/head))
Merge: [`1b776c1bcdf25548a06182854ac861a45b622098`](https://github.com/NixOS/nixpkgs/commit/1b776c1bcdf25548a06182854ac861a45b622098)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955503426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdrghdrvs6j8b5ay09bmmkdnrn12l4pg-uhdm-1.88 \
  /nix/store/xmlab5iyhc7p8yflc1p9gxq3j3m27x20-surelog-1.87
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/82mlvkc7ppmm3cbkjnh4rqnvb17shclf-surelog-1.87 \
  /nix/store/c9qwvfygg597d2b5fmvpfg44n9kll4jf-uhdm-1.88
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rfa7zprwfms42zbs0d4z2iyv53zpz6x-uhdm-1.88 \
  /nix/store/q2za88arq9mpp2ms9zpi2kn8rpd4x13l-surelog-1.87
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uhdm
- surelog

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uhdm
- surelog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- surelog
- uhdm
