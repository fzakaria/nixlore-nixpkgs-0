From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.19.8 -> 2.19.9
Date: Sat, 21 Nov 2026 22:23:52 +0000
Message-ID: <591274.c7070152108@nixpkgs.nixlore.dev>
In-Reply-To: <591274@nixpkgs.nixlore.dev>
References: <591274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591274#issuecomment-7070152108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591274`
Commit: [`04bd25b218c8ccb89e0368c2619d1f0438ea59dd`](https://github.com/NixOS/nixpkgs/commit/04bd25b218c8ccb89e0368c2619d1f0438ea59dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04bd25b218c8ccb89e0368c2619d1f0438ea59dd..pull/591274/head))
Merge: [`cf1751f90f846c4f92c0258ec6405366800a421d`](https://github.com/NixOS/nixpkgs/commit/cf1751f90f846c4f92c0258ec6405366800a421d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955934355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w0mhzcw8xw9mlpjv1ynamcf2lkskdnq-igv-2.19.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nr4fb3a3d5namwxyn1x5zmqzx86ds8gq-igv-2.19.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9hchxhr6ims607fjy4pwl3gcp8a3c30q-igv-2.19.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- igv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- igv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- igv
