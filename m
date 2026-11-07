From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 8.9.0 -> 8.10.1
Date: Sat, 07 Nov 2026 08:08:22 +0000
Message-ID: <584180.c6704299701@nixpkgs.nixlore.dev>
In-Reply-To: <584180@nixpkgs.nixlore.dev>
References: <584180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584180#issuecomment-6704299701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584180`
Commit: [`1837a131e2a16e40ff852019bdae9bf99422b3e7`](https://github.com/NixOS/nixpkgs/commit/1837a131e2a16e40ff852019bdae9bf99422b3e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1837a131e2a16e40ff852019bdae9bf99422b3e7..pull/584180/head))
Merge: [`454b5b44511603af3ec5efce418d3af73d94faa5`](https://github.com/NixOS/nixpkgs/commit/454b5b44511603af3ec5efce418d3af73d94faa5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42353905396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkv7kn9v2bqjhy3frrwgmk9ihqp7has6-melos-8.10.1 \
  /nix/store/f2z2q0zr9sdzck60c6kwf26xkn6lyllv-melos-8.10.1-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7cm667is9qrrkhhimwfyrnq7np5nkcl9-melos-8.10.1-pubcache \
  /nix/store/sgnh6s96syx21gr0i898k7mz5v0d3mw0-melos-8.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7annzqgx148jsvrm7l0bb4v9c05admr-melos-8.10.1 \
  /nix/store/5r3s13yrljphpnkwyh4ci72p6mafsjqd-melos-8.10.1-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- melos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- melos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- melos
