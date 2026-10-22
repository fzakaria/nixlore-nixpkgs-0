From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.15.1 -> 1.17.1
Date: Thu, 22 Oct 2026 16:50:33 +0000
Message-ID: <563715.c6346245112@nixpkgs.nixlore.dev>
In-Reply-To: <563715@nixpkgs.nixlore.dev>
References: <563715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563715#issuecomment-6346245112
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563715`
Commit: [`1a58ed42d5dee66dbea3700b7130ac2c6964b487`](https://github.com/NixOS/nixpkgs/commit/1a58ed42d5dee66dbea3700b7130ac2c6964b487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a58ed42d5dee66dbea3700b7130ac2c6964b487..pull/563715/head))
Merge: [`de4e880aa00dc28e34d4c863726f3740f907eb5d`](https://github.com/NixOS/nixpkgs/commit/de4e880aa00dc28e34d4c863726f3740f907eb5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39811832153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3s39wlnib5nv95wxr4f3ss7jlwm9h9pi-fwup-1.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/600zs4s5kn11b9vw5advqs8qlfnv713r-fwup-1.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0dshccqyk1la93x6ccw5fivrzfb9dvl-fwup-1.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fwup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fwup

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fwup
