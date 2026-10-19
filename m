From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom-surface: update patches
Date: Mon, 19 Oct 2026 03:59:49 +0000
Message-ID: <575773.c6259342727@nixpkgs.nixlore.dev>
In-Reply-To: <575773@nixpkgs.nixlore.dev>
References: <575773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575773#issuecomment-6259342727
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575773`
Commit: [`c3c4c9795b8860fc78c6a6c6ed9fc97ba579d43b`](https://github.com/NixOS/nixpkgs/commit/c3c4c9795b8860fc78c6a6c6ed9fc97ba579d43b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3c4c9795b8860fc78c6a6c6ed9fc97ba579d43b..pull/575773/head))
Merge: [`35d4c8e709d6a9d19e66948a70e4364891f891e6`](https://github.com/NixOS/nixpkgs/commit/35d4c8e709d6a9d19e66948a70e4364891f891e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39197043059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/368vxqj4gf4ksymk614jdbshl0lwxjm1-libwacom-surface-2.20.0-dev \
  /nix/store/xc9j8ddax0sf2ciyk3b5khl50mcgfc8f-libwacom-surface-2.20.0-bin \
  /nix/store/0v865wcnk3dx0wiwfikgkv70l61i9csq-libwacom-surface-2.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ij53kdgjswfnd96iv6yr3v23z684ppbl-libwacom-surface-2.20.0-dev \
  /nix/store/kq5llcq782xnrd4f7m6x1mh7dv7kblwv-libwacom-surface-2.20.0 \
  /nix/store/wvmwfvykdmkr1wfs7ryk9jzv5k17av0d-libwacom-surface-2.20.0-bin
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libwacom-surface

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libwacom-surface

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
