From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbrr: 1.25.0 -> 1.27.0
Date: Sat, 14 Nov 2026 23:26:43 +0000
Message-ID: <588298.c6885876289@nixpkgs.nixlore.dev>
In-Reply-To: <588298@nixpkgs.nixlore.dev>
References: <588298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588298#issuecomment-6885876289
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588298`
Commit: [`c8dc8e698c516b5345b6f17aff9c4f557aba428e`](https://github.com/NixOS/nixpkgs/commit/c8dc8e698c516b5345b6f17aff9c4f557aba428e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8dc8e698c516b5345b6f17aff9c4f557aba428e..pull/588298/head))
Merge: [`f41bb47639432b306bc42684837b82f643087dee`](https://github.com/NixOS/nixpkgs/commit/f41bb47639432b306bc42684837b82f643087dee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43651234418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3mgbg0nhkxb52m597fwg76yp0abdzx3-mkbrr-1.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rpv3ak9gdp6fpw5xyppbdaxp1pwd9z4x-mkbrr-1.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4l36prsvs901gl8afgmnc498i0j9nyjc-mkbrr-1.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mkbrr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mkbrr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mkbrr
