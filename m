From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x: fix CMake 4.0 build failure
Date: Thu, 16 Oct 2025 07:02:19 +0000
Message-ID: <452494.c3409460371@nixpkgs.nixlore.dev>
In-Reply-To: <452494@nixpkgs.nixlore.dev>
References: <452494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452494#issuecomment-3409460371
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452494`
Commit: [`159794b35e364fa99c38e881cf221a552494ee10`](https://github.com/NixOS/nixpkgs/commit/159794b35e364fa99c38e881cf221a552494ee10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/159794b35e364fa99c38e881cf221a552494ee10..pull/452494/head))
Merge: [`315f200e2089bbe90810f9b02575087bddde53f1`](https://github.com/NixOS/nixpkgs/commit/315f200e2089bbe90810f9b02575087bddde53f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18552859901

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452494-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3m6f8qfnc0i252mykfw41wxzcjgcfxn5-snes9x-gtk-1.63
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452494-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79sqnj02xyr0hy9qv4dfijyw9hiiv326-snes9x-gtk-1.63
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snes9x-gtk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- snes9x-gtk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
