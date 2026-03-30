From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bine: init at 0.10.2
Date: Mon, 30 Mar 2026 08:05:33 +0000
Message-ID: <504918.c4153064032@nixpkgs.nixlore.dev>
In-Reply-To: <504918@nixpkgs.nixlore.dev>
References: <504918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504918#issuecomment-4153064032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504918`
Commit: [`691e35b486408c68dd5df458a0ee0e4d5679aa3d`](https://github.com/NixOS/nixpkgs/commit/691e35b486408c68dd5df458a0ee0e4d5679aa3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/691e35b486408c68dd5df458a0ee0e4d5679aa3d..pull/504918/head))
Merge: [`5dbb8ed01895cb1041975e953aeb780923b89d7e`](https://github.com/NixOS/nixpkgs/commit/5dbb8ed01895cb1041975e953aeb780923b89d7e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23734142155

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504918-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ik8rfxn6mzznmy965in45ayqjqnn1fy1-bine-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504918-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sr6yqbqca86mkn6ql7g2s8g0raf7clrc-bine-0.10.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504918-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ppfc8ig18vsbghnz9k440hyvyg92wl8-bine-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504918-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gk5z6paqsa9npk2xkp95gk2psqvss5q-bine-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bine

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bine
