From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-shell: fix build
Date: Thu, 20 Nov 2025 21:05:05 +0000
Message-ID: <462814.c3560041762@nixpkgs.nixlore.dev>
In-Reply-To: <462814@nixpkgs.nixlore.dev>
References: <462814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462814#issuecomment-3560041762
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462814`
Commit: [`b0c718c0a32aabecb09e69279829f3dfad3b48ad`](https://github.com/NixOS/nixpkgs/commit/b0c718c0a32aabecb09e69279829f3dfad3b48ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0c718c0a32aabecb09e69279829f3dfad3b48ad..pull/462814/head))
Merge: [`1a62ea5858f913b35b1b44791619a8be1b03dff5`](https://github.com/NixOS/nixpkgs/commit/1a62ea5858f913b35b1b44791619a8be1b03dff5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19550959038

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462814-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3w5yd8dicr94q24rhgsw160i5s9ymk8v-aws-shell-0.2.2 \
  /nix/store/c6zzhr0v06v6yl7751mm08g4wa0sk97i-aws-shell-0.2.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462814-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0p23cmnph762wj4xh71fhqnqlid1firw-aws-shell-0.2.2 \
  /nix/store/5dp1n76kw6i08sqgv5cwq7wxrkhvjqb5-aws-shell-0.2.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462814-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbjhc57v1b6q3h6vw1i35rwvi1fhs8cf-aws-shell-0.2.2 \
  /nix/store/k3kqqx8kbqa1dpi3a8yp5mmqvw8n45v8-aws-shell-0.2.2-dist
```
---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- aws-shell
- aws-shell.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- aws-shell
- aws-shell.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- aws-shell
- aws-shell.dist
