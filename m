From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcrd: 2.1.5 -> 2.1.7
Date: Fri, 23 Oct 2026 10:10:14 +0000
Message-ID: <554035.c6362528523@nixpkgs.nixlore.dev>
In-Reply-To: <554035@nixpkgs.nixlore.dev>
References: <554035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554035#issuecomment-6362528523
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554035`
Commit: [`37359fd91ca0556c0df27fd9e5a2f1018c3cea22`](https://github.com/NixOS/nixpkgs/commit/37359fd91ca0556c0df27fd9e5a2f1018c3cea22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37359fd91ca0556c0df27fd9e5a2f1018c3cea22..pull/554035/head))
Merge: [`2dbd4611f4c3708d70be665fb4374ece4c3ddbac`](https://github.com/NixOS/nixpkgs/commit/2dbd4611f4c3708d70be665fb4374ece4c3ddbac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39935993543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01wks1ank4i5m5s984qbfqiirnf4zyln-dcrd-2.1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6k533hz407xf7gxpzajk9sfi4abksyn-dcrd-2.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g9bi8aqb20q576xmkvi1cy0807x7jw97-dcrd-2.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dcrd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dcrd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dcrd
