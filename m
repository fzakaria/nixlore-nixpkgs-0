From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valent: replace gdk-pixbuf with libglycin, remove now default flag
Date: Fri, 21 Nov 2025 23:57:01 +0000
Message-ID: <463618.c3565030728@nixpkgs.nixlore.dev>
In-Reply-To: <463618@nixpkgs.nixlore.dev>
References: <463618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463618#issuecomment-3565030728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463618`
Commit: [`d781be818e5678f9687ceafcae423cb8244d3b53`](https://github.com/NixOS/nixpkgs/commit/d781be818e5678f9687ceafcae423cb8244d3b53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d781be818e5678f9687ceafcae423cb8244d3b53..pull/463618/head))
Merge: [`24dc31fff612b7201a807d9b7fec6fd12a64f829`](https://github.com/NixOS/nixpkgs/commit/24dc31fff612b7201a807d9b7fec6fd12a64f829)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19586639485

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463618-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fs5c02wm3p8fki3k1xgacl9rb4dnaym5-valent-1.0.0.alpha.49
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463618-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbf9fbbxz0spgw4ryqjvbp19y3swyqk3-valent-1.0.0.alpha.49
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- valent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- valent

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
