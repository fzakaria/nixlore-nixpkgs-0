From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iminuit: 2.32.0 -> 2.33.0
Date: Thu, 22 Oct 2026 04:49:09 +0000
Message-ID: <565979.c6332976029@nixpkgs.nixlore.dev>
In-Reply-To: <565979@nixpkgs.nixlore.dev>
References: <565979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565979#issuecomment-6332976029
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 565979`
Commit: [`b6adbe452cb61a740a56a251d75c154ce06220d9`](https://github.com/NixOS/nixpkgs/commit/b6adbe452cb61a740a56a251d75c154ce06220d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6adbe452cb61a740a56a251d75c154ce06220d9..pull/565979/head))
Merge: [`790475519e1921aa29d193fcb8197198ca5a261e`](https://github.com/NixOS/nixpkgs/commit/790475519e1921aa29d193fcb8197198ca5a261e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39723627811/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxlmak37636b78l69amznz6dpkr83hy5-python3.14-iminuit-2.33.0 \
  /nix/store/347a35h30688l4xgcjx4zf3469sgrqrr-professor-2.5.8 \
  /nix/store/dcxj4ykrlfm4h0igdy0d5s8i9hmsndjb-python3.14-iminuit-2.33.0-dist \
  /nix/store/wwbyvj0f3bhpjfpbx72fgjdpwf5rjy45-python3.13-iminuit-2.33.0-dist \
  /nix/store/3i7y803kwb2fb8rd6qmklksiljjkmqd1-python3.13-iminuit-2.33.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhbp657f0dlq9yrng7fh0f2vnx02r2g5-python3.13-iminuit-2.33.0-dist \
  /nix/store/bh7fx43zyr2v1bv5qhb5avgqg7dyqjf5-python3.14-iminuit-2.33.0 \
  /nix/store/s4f1yrp0318dafh22mi4wiaxsa5nqrbn-python3.14-iminuit-2.33.0-dist \
  /nix/store/ca8i36dp70z8y6b2b6j781r6hbdyfnvc-professor-2.5.8 \
  /nix/store/i8dcz1z4ld9yv5wd25w85pgaflw50dph-python3.13-iminuit-2.33.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0y1vq7jwjpb159cfp5qy7a2ivjbb3x39-python3.13-iminuit-2.33.0-dist \
  /nix/store/7c345wfvmg5p2f075cvxw7ppy9lgymjn-professor-2.5.8 \
  /nix/store/8kyvd01gj7d0w13sljgfp6mpb2lwx2b6-python3.14-iminuit-2.33.0 \
  /nix/store/d5v8vv40mb41931z9p8s0g70km2yrsaw-python3.14-iminuit-2.33.0-dist \
  /nix/store/zxq3vnw2pprizpsdyb75m0n0qy4jcpk9-python3.13-iminuit-2.33.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.iminuit
- python313Packages.iminuit
- professor

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.iminuit
- python313Packages.iminuit
- professor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- professor
- python313Packages.iminuit
- python314Packages.iminuit
