From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonds: 1.1-unstable-2026-08-24 -> 1.1-unstable-2026-10-27
Date: Tue, 03 Nov 2026 10:34:27 +0000
Message-ID: <581255.c6601297791@nixpkgs.nixlore.dev>
In-Reply-To: <581255@nixpkgs.nixlore.dev>
References: <581255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581255#issuecomment-6601297791
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581255`
Commit: [`e1997fb32e3ab776f7e7ee4c6be2ad9524d61a21`](https://github.com/NixOS/nixpkgs/commit/e1997fb32e3ab776f7e7ee4c6be2ad9524d61a21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1997fb32e3ab776f7e7ee4c6be2ad9524d61a21..pull/581255/head))
Merge: [`07fcb9eeb0f2948172f9dc71e7a4515766076a99`](https://github.com/NixOS/nixpkgs/commit/07fcb9eeb0f2948172f9dc71e7a4515766076a99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41618085368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1mbcz50nb10is1w6i620cdrmfnya038l-melonds-1.1-unstable-2026-10-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6a1m87g9bag3yvzphvpqj4ir4n4q0fvc-melonds-1.1-unstable-2026-10-27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxc0mabaf3gwri925rqfha9ky4ag3fh3-melonds-1.1-unstable-2026-10-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- melonds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- melonds

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- melonds
