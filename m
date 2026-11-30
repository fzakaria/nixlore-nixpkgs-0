From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx-sh: 0.0.16 -> 0.0.18
Date: Mon, 30 Nov 2026 04:37:50 +0000
Message-ID: <595356.c7268944030@nixpkgs.nixlore.dev>
In-Reply-To: <595356@nixpkgs.nixlore.dev>
References: <595356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595356#issuecomment-7268944030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595356`
Commit: [`2d372fa9b781a532225455e34be276151c0d8513`](https://github.com/NixOS/nixpkgs/commit/2d372fa9b781a532225455e34be276151c0d8513) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d372fa9b781a532225455e34be276151c0d8513..pull/595356/head))
Merge: [`8954d60fc5296fb9844949ef7ce87a4676265cd2`](https://github.com/NixOS/nixpkgs/commit/8954d60fc5296fb9844949ef7ce87a4676265cd2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353062862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qzmfxxafr396rd6pv1mlbwkmmijmv3w-fx-sh-0.0.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kxhngil389lgalw7g2y5yr0xr8wjjvr4-fx-sh-0.0.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/llikf703p9x84xvwldkrmi6vhlf970fi-fx-sh-0.0.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fx-sh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fx-sh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fx-sh
