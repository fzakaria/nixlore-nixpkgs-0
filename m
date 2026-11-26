From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumppad: 0.29.0 -> 0.30.0
Date: Thu, 26 Nov 2026 02:10:14 +0000
Message-ID: <593154.c7180530226@nixpkgs.nixlore.dev>
In-Reply-To: <593154@nixpkgs.nixlore.dev>
References: <593154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593154#issuecomment-7180530226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593154`
Commit: [`e8cd3bfb5ae5778928872d23a45f6db8b4880c06`](https://github.com/NixOS/nixpkgs/commit/e8cd3bfb5ae5778928872d23a45f6db8b4880c06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8cd3bfb5ae5778928872d23a45f6db8b4880c06..pull/593154/head))
Merge: [`a8e6c6448a32cc143c134a3d1ce55ad0a736c1ed`](https://github.com/NixOS/nixpkgs/commit/a8e6c6448a32cc143c134a3d1ce55ad0a736c1ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45739739771/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcj86mqii28dgpgrws2k6nzy9gvw0sng-jumppad-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ism11r308abffh5q0cnkhgypqpk2r0fv-jumppad-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8h24iskxk408cj27ypjwkgdjc1vzb4k-jumppad-0.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jumppad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jumppad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jumppad
