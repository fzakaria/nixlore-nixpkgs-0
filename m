From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proximity-sort: 1.3.0 -> 1.3.1
Date: Thu, 26 Nov 2026 01:15:22 +0000
Message-ID: <593367.c7179589450@nixpkgs.nixlore.dev>
In-Reply-To: <593367@nixpkgs.nixlore.dev>
References: <593367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593367#issuecomment-7179589450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593367`
Commit: [`a580f898ed2b7e4585f5839334ee493da7dc90dc`](https://github.com/NixOS/nixpkgs/commit/a580f898ed2b7e4585f5839334ee493da7dc90dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a580f898ed2b7e4585f5839334ee493da7dc90dc..pull/593367/head))
Merge: [`0d09743eb9087f2d3628882e545ba5caa2c396e7`](https://github.com/NixOS/nixpkgs/commit/0d09743eb9087f2d3628882e545ba5caa2c396e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45733962386/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0i08qf8g9p1bs7db1wq2nm0yp01ykm0g-proximity-sort-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxj4n0ac0wzy2n8f6mmfnwv0irrihjg5-proximity-sort-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4kygy5l5mmrqpaibsz8vahf9hkbb1z2h-proximity-sort-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proximity-sort

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proximity-sort

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proximity-sort
