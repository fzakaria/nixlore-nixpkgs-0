From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defuddle: 0.19.5 -> 0.19.6
Date: Tue, 03 Nov 2026 10:44:36 +0000
Message-ID: <581211.c6601541693@nixpkgs.nixlore.dev>
In-Reply-To: <581211@nixpkgs.nixlore.dev>
References: <581211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581211#issuecomment-6601541693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581211`
Commit: [`5362904c34448eadc42c04876d999d879bee21b5`](https://github.com/NixOS/nixpkgs/commit/5362904c34448eadc42c04876d999d879bee21b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5362904c34448eadc42c04876d999d879bee21b5..pull/581211/head))
Merge: [`57acba4d9dd97e87045ec8f048cb5b71986ae36c`](https://github.com/NixOS/nixpkgs/commit/57acba4d9dd97e87045ec8f048cb5b71986ae36c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41619496602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv4a0f563j5z0acpj9jg9vschg7rxldn-defuddle-0.19.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wq67hmxggc1yp0v3iidv3sdlrz6mwz7p-defuddle-0.19.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzgrddz1y68q5d8nlvyq4zwshwpr343q-defuddle-0.19.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- defuddle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- defuddle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- defuddle
