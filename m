From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.5.8 -> 0.5.9
Date: Thu, 12 Mar 2026 07:29:58 +0000
Message-ID: <499151.c4044606549@nixpkgs.nixlore.dev>
In-Reply-To: <499151@nixpkgs.nixlore.dev>
References: <499151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499151#issuecomment-4044606549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499151`
Commit: [`8cf4fc691b5db3bc5563fc556a5e9b6f5be3040e`](https://github.com/NixOS/nixpkgs/commit/8cf4fc691b5db3bc5563fc556a5e9b6f5be3040e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cf4fc691b5db3bc5563fc556a5e9b6f5be3040e..pull/499151/head))
Merge: [`622471fb81417fe1f472b8b3e485d4e1be17308d`](https://github.com/NixOS/nixpkgs/commit/622471fb81417fe1f472b8b3e485d4e1be17308d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22990803031

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499151-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lb6lrrcavknpvfrsdrp9x18a77b6z490-treemd-0.5.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499151-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x7d5q3fxhjkmlbz5zz85qc9am07imx91-treemd-0.5.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499151-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f07xvjsv40078z8z8da7w71b35mk28zr-treemd-0.5.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499151-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b145cqgqg0mkvch7qz2nwv5gnwap1i8i-treemd-0.5.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
