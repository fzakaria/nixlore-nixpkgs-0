From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: 4.17.0 -> 5.0.0
Date: Sun, 29 Mar 2026 07:01:35 +0000
Message-ID: <504335.c4149590751@nixpkgs.nixlore.dev>
In-Reply-To: <504335@nixpkgs.nixlore.dev>
References: <504335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504335#issuecomment-4149590751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504335`
Commit: [`440bb59edd7e333bcb75d71dc7542e902c021901`](https://github.com/NixOS/nixpkgs/commit/440bb59edd7e333bcb75d71dc7542e902c021901) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/440bb59edd7e333bcb75d71dc7542e902c021901..pull/504335/head))
Merge: [`da8afe3910c86b8beef972af74e3bcab06344947`](https://github.com/NixOS/nixpkgs/commit/da8afe3910c86b8beef972af74e3bcab06344947)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23703463397

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504335-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kpxyfrxqgx9g86h5rz2a7qz11hd5msi7-mitra-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504335-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qg95r5azi3xcmhiy67i70m8cwzbp2p1-mitra-5.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504335-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j2g5xfkdqqs7li6jij3bhazpq7r4sgk4-mitra-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504335-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/99grvxgdqh10a4id2h03zvnpfyilf7w0-mitra-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mitra

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mitra

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mitra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mitra
