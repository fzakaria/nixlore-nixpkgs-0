From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2026-08-02
Date: Mon, 06 Apr 2026 07:12:58 +0000
Message-ID: <507192.c4190860724@nixpkgs.nixlore.dev>
In-Reply-To: <507192@nixpkgs.nixlore.dev>
References: <507192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507192#issuecomment-4190860724
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507192`
Commit: [`ed952a8f64b6e29437596a21d1d4a975f10c554a`](https://github.com/NixOS/nixpkgs/commit/ed952a8f64b6e29437596a21d1d4a975f10c554a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed952a8f64b6e29437596a21d1d4a975f10c554a..pull/507192/head))
Merge: [`fc5806bbd3e8a4bcb805ee7eba266f41494ee608`](https://github.com/NixOS/nixpkgs/commit/fc5806bbd3e8a4bcb805ee7eba266f41494ee608)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24022570083

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507192-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/md1mx0viza6hk1qkn6x8rhx2khc4ma8s-jqjq-0-unstable-2026-03-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507192-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrsq0bpwgqlm9dnm3sp7mxvgdydccyb3-jqjq-0-unstable-2026-03-30
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507192-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2zh1rh4bpzlw0lvd5zk60gah9npccv6-jqjq-0-unstable-2026-03-30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507192-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3snayq35plaqaxa7mxksb511wa9iiknf-jqjq-0-unstable-2026-03-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jqjq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jqjq

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jqjq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jqjq
