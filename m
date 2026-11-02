From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 5.5.1 -> 5.6.0
Date: Mon, 02 Nov 2026 10:01:06 +0000
Message-ID: <572080.c6574299133@nixpkgs.nixlore.dev>
In-Reply-To: <572080@nixpkgs.nixlore.dev>
References: <572080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572080#issuecomment-6574299133
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572080`
Commit: [`e42fcbe4a65e4990f74eaaed61d3dccacecfe587`](https://github.com/NixOS/nixpkgs/commit/e42fcbe4a65e4990f74eaaed61d3dccacecfe587) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e42fcbe4a65e4990f74eaaed61d3dccacecfe587..pull/572080/head))
Merge: [`292cf771cc04617bc8f66f4072b9d83e31503413`](https://github.com/NixOS/nixpkgs/commit/292cf771cc04617bc8f66f4072b9d83e31503413)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423839522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2vsng5cl2h4p83wfx6hpb0hbnzhnqpg-lego-5.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvsahdy0yb8jzhwgy45x0nfcki9r4fx9-lego-5.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qgdl4145zd8j1gfz0jcdh97awij79gba-lego-5.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lego
