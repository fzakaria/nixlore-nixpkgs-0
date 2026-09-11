From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.9.0 -> 17.10.0
Date: Fri, 11 Sep 2026 03:37:21 +0000
Message-ID: <562075.c5629072780@nixpkgs.nixlore.dev>
In-Reply-To: <562075@nixpkgs.nixlore.dev>
References: <562075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562075#issuecomment-5629072780
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562075`
Commit: [`211a4f21db048b85a074e66775650501c01b80e4`](https://github.com/NixOS/nixpkgs/commit/211a4f21db048b85a074e66775650501c01b80e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/211a4f21db048b85a074e66775650501c01b80e4..pull/562075/head))
Merge: [`adab86323f9c00450e42827622f1ffaae4658f54`](https://github.com/NixOS/nixpkgs/commit/adab86323f9c00450e42827622f1ffaae4658f54)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/34558576830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dcb4hz9dwy5km1pb28lyqq09q8khdasb-topgrade-17.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mckp0mb1gaf9qc7h6xaa4v0wybygkkaj-topgrade-17.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/9c9fbi2a6nan20z3ia2s31ay99z1dwq7-topgrade-17.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
