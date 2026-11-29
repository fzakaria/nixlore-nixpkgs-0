From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoscan: 0.3.6 -> 0.4.0
Date: Sun, 29 Nov 2026 05:52:04 +0000
Message-ID: <594870.c7251506273@nixpkgs.nixlore.dev>
In-Reply-To: <594870@nixpkgs.nixlore.dev>
References: <594870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594870#issuecomment-7251506273
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594870`
Commit: [`2d598185520995bd42193ca04655954bf21e4b5c`](https://github.com/NixOS/nixpkgs/commit/2d598185520995bd42193ca04655954bf21e4b5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d598185520995bd42193ca04655954bf21e4b5c..pull/594870/head))
Merge: [`3abb3d5573a741c724b6ea7f8a4094217909ae86`](https://github.com/NixOS/nixpkgs/commit/3abb3d5573a741c724b6ea7f8a4094217909ae86)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230190595/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdfq8izqwirwp2bnbhvwzjp0r87mg49b-protoscan-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0g8c6jqwm6a439mgh0j8hbi0y7qximb-protoscan-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pa1j7jjhg6qfvkswzl0xsc41i1fys446-protoscan-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protoscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protoscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protoscan
