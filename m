From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: 7.8.12 -> 7.8.32
Date: Fri, 30 Oct 2026 07:30:11 +0000
Message-ID: <580086.c6517398113@nixpkgs.nixlore.dev>
In-Reply-To: <580086@nixpkgs.nixlore.dev>
References: <580086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580086#issuecomment-6517398113
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580086`
Commit: [`a08439770ab7f3dc681a881deab5045a5f00b878`](https://github.com/NixOS/nixpkgs/commit/a08439770ab7f3dc681a881deab5045a5f00b878) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a08439770ab7f3dc681a881deab5045a5f00b878..pull/580086/head))
Merge: [`46047cc92aa32a7367ca07bfc9111bfc13bc28a3`](https://github.com/NixOS/nixpkgs/commit/46047cc92aa32a7367ca07bfc9111bfc13bc28a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019903007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/448ngci5f04fac9nmdx7aliq536qzgiq-vscode-extension-kilocode-Kilo-Code-7.8.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1f7br3r8jfryz5lly96zyrwdzn2251cr-vscode-extension-kilocode-Kilo-Code-7.8.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n153c4469a0pgdb80mphczvnk3vij1z2-vscode-extension-kilocode-Kilo-Code-7.8.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.kilocode.kilo-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.kilocode.kilo-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.kilocode.kilo-code
