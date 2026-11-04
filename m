From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-nu: 0.17.2 -> 0.18.4
Date: Wed, 04 Nov 2026 08:43:27 +0000
Message-ID: <568483.c6626552753@nixpkgs.nixlore.dev>
In-Reply-To: <568483@nixpkgs.nixlore.dev>
References: <568483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568483#issuecomment-6626552753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568483`
Commit: [`085561ca9e1db87acfe84f40970819274508a08c`](https://github.com/NixOS/nixpkgs/commit/085561ca9e1db87acfe84f40970819274508a08c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/085561ca9e1db87acfe84f40970819274508a08c..pull/568483/head))
Merge: [`6b04501d3ab07787820b02a71e9a0ecaface6264`](https://github.com/NixOS/nixpkgs/commit/6b04501d3ab07787820b02a71e9a0ecaface6264)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797600403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m35ijz9v67v5wmdwdfg0jaycp6dzk3p4-http-nu-0.18.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmra7ac3jh1zq9hg1ccza4klq6rh08ma-http-nu-0.18.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/as67q2yz9i2s6bwzgwfsifrdm32arrhq-http-nu-0.18.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- http-nu
