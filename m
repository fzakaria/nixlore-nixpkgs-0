From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: deprecate phases
Date: Sun, 12 Oct 2025 18:47:46 +0000
Message-ID: <451425.c3395215850@nixpkgs.nixlore.dev>
In-Reply-To: <451425@nixpkgs.nixlore.dev>
References: <451425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451425#issuecomment-3395215850
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451425`
Commit: [`fc688014b5ade19e3fa8776810735450ae0b4ec6`](https://github.com/NixOS/nixpkgs/commit/fc688014b5ade19e3fa8776810735450ae0b4ec6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc688014b5ade19e3fa8776810735450ae0b4ec6..pull/451425/head))
Merge: [`1e084825729f0f886efa3b17d053ecc339ff409f`](https://github.com/NixOS/nixpkgs/commit/1e084825729f0f886efa3b17d053ecc339ff409f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18447980273

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451425-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7m2i43khykwnaz6risxq99irkxphjbr-gemini-cli-bin-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451425-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycbp4wfk82f426fkhkmxa5ffaz395xn5-gemini-cli-bin-0.8.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451425-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnx12s29m380prjkksxy5mdljls1jlz8-gemini-cli-bin-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451425-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbkh8rfv0cw57mrg3rfa7xcg03795plj-gemini-cli-bin-0.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gemini-cli-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gemini-cli-bin
