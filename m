From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debcraft: 0.9.5 -> 1.0.0
Date: Fri, 30 Oct 2026 10:15:47 +0000
Message-ID: <579470.c6520292381@nixpkgs.nixlore.dev>
In-Reply-To: <579470@nixpkgs.nixlore.dev>
References: <579470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579470#issuecomment-6520292381
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579470`
Commit: [`22dd7d00682021031592a716304cb29091a6765e`](https://github.com/NixOS/nixpkgs/commit/22dd7d00682021031592a716304cb29091a6765e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22dd7d00682021031592a716304cb29091a6765e..pull/579470/head))
Merge: [`7a0e96de10b570e2d29cca6f26b410ed5c6abd70`](https://github.com/NixOS/nixpkgs/commit/7a0e96de10b570e2d29cca6f26b410ed5c6abd70)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41036651278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nvdnwwvpzlkbjfl1pd5dm2sjjq2x8hcx-debcraft-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc4hiivhhhnpmp7416ljvkqcf7j23mz2-debcraft-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q47hj6mjcwflnrlrm1p0qw7yd98idv59-debcraft-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- debcraft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- debcraft

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- debcraft
