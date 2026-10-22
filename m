From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnmic: 0.48.0 -> 0.50.0
Date: Thu, 22 Oct 2026 11:26:39 +0000
Message-ID: <565209.c6339595806@nixpkgs.nixlore.dev>
In-Reply-To: <565209@nixpkgs.nixlore.dev>
References: <565209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565209#issuecomment-6339595806
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565209`
Commit: [`9b8b2f1758543974bbfd53b0920487f42567b674`](https://github.com/NixOS/nixpkgs/commit/9b8b2f1758543974bbfd53b0920487f42567b674) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b8b2f1758543974bbfd53b0920487f42567b674..pull/565209/head))
Merge: [`1154b1d15dfefecdb6115840ef2b3ab66a145c7e`](https://github.com/NixOS/nixpkgs/commit/1154b1d15dfefecdb6115840ef2b3ab66a145c7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39768695208/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w31dzlkk2zx7gfnrd3vjds561p0q3dg6-gnmic-0.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggwz3xraxfdgrwnmair7qbvpywypkmiw-gnmic-0.49.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6b6wvqrrcz8x62649yrgw3368d6bfbg-gnmic-0.49.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnmic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnmic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnmic
