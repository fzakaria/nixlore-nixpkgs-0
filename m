From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: 1.28.1 -> 1.29.1
Date: Mon, 19 Oct 2026 10:55:21 +0000
Message-ID: <575758.c6265570346@nixpkgs.nixlore.dev>
In-Reply-To: <575758@nixpkgs.nixlore.dev>
References: <575758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575758#issuecomment-6265570346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575758`
Commit: [`baa660d869d459fc1fec5b86057ef12cc3dff298`](https://github.com/NixOS/nixpkgs/commit/baa660d869d459fc1fec5b86057ef12cc3dff298) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/baa660d869d459fc1fec5b86057ef12cc3dff298..pull/575758/head))
Merge: [`a148082ce8e5fbe7a2a7bf7eb2b99727918b9b46`](https://github.com/NixOS/nixpkgs/commit/a148082ce8e5fbe7a2a7bf7eb2b99727918b9b46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39240290486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anmlqdfq6y6fryj08wh3ahiiz8jdi4qc-komga-1.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbiw84mliv3i0gcdv6wr70s825b6hnsw-komga-1.29.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsm97wm93a8fc8w0a06hasmk15g1fywc-komga-1.29.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- komga

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- komga

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- komga
