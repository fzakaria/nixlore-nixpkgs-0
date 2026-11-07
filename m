From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-wsl: 0.104.3 -> 1.104.7
Date: Sat, 07 Nov 2026 10:16:27 +0000
Message-ID: <578824.c6705509846@nixpkgs.nixlore.dev>
In-Reply-To: <578824@nixpkgs.nixlore.dev>
References: <578824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578824#issuecomment-6705509846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578824`
Commit: [`01315633093bd8768ce2f2bd603a17d58e43cb44`](https://github.com/NixOS/nixpkgs/commit/01315633093bd8768ce2f2bd603a17d58e43cb44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01315633093bd8768ce2f2bd603a17d58e43cb44..pull/578824/head))
Merge: [`cb89bf513cb18fa8083833f8c3884643280b120f`](https://github.com/NixOS/nixpkgs/commit/cb89bf513cb18fa8083833f8c3884643280b120f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42362932095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8yg0si4ri4bqq1fggjxnsvnf8azhbxxf-vscode-extension-ms-vscode-remote-remote-wsl-1.104.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b89ix78n3mv9ip0xh89gcs5ra8fm7pjp-vscode-extension-ms-vscode-remote-remote-wsl-1.104.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ly3ccfjsb0g8n1sn81gisyl75sp7i29g-vscode-extension-ms-vscode-remote-remote-wsl-1.104.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-wsl
