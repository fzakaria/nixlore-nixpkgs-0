From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: 7.8.3 -> 7.8.12
Date: Tue, 20 Oct 2026 05:13:29 +0000
Message-ID: <574811.c6283920617@nixpkgs.nixlore.dev>
In-Reply-To: <574811@nixpkgs.nixlore.dev>
References: <574811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574811#issuecomment-6283920617
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574811`
Commit: [`c2084854cca2ba6a9efe0021961b183fdb104795`](https://github.com/NixOS/nixpkgs/commit/c2084854cca2ba6a9efe0021961b183fdb104795) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2084854cca2ba6a9efe0021961b183fdb104795..pull/574811/head))
Merge: [`a0d4fb741fe730bc36f46c7f457c3189cd618fb1`](https://github.com/NixOS/nixpkgs/commit/a0d4fb741fe730bc36f46c7f457c3189cd618fb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39373126282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lisk71hgiad9h380nm59w0i3qlcghdyn-vscode-extension-kilocode-Kilo-Code-7.8.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wp8z2wfjf009gkh6grxdw2qswlyr9dqj-vscode-extension-kilocode-Kilo-Code-7.8.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns3yv858c1mw76p8yd658m1ih592q8b6-vscode-extension-kilocode-Kilo-Code-7.8.12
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
