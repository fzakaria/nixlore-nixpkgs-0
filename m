From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet: 1.41.2 -> 1.43.1
Date: Thu, 22 Oct 2026 21:06:16 +0000
Message-ID: <561753.c6351309964@nixpkgs.nixlore.dev>
In-Reply-To: <561753@nixpkgs.nixlore.dev>
References: <561753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561753#issuecomment-6351309964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561753`
Commit: [`a96b980faa72e16557e9f06faad280009ea757f7`](https://github.com/NixOS/nixpkgs/commit/a96b980faa72e16557e9f06faad280009ea757f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a96b980faa72e16557e9f06faad280009ea757f7..pull/561753/head))
Merge: [`9603592b2cdb277721331de97f04a6133602ae13`](https://github.com/NixOS/nixpkgs/commit/9603592b2cdb277721331de97f04a6133602ae13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39851400456/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/246z57kdz4gdk7pi4m1illdgglz7335x-janet-1.42.1 \
  /nix/store/vv5h8fqgap0s34lg4k95hnb2cz56lz5l-jpm-1.2.0 \
  /nix/store/58f81x3wvg37wzp4dj372d9yl8zmhfjy-tic-80-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qa6v88qz4p6vvp401rdsch6rhb6dfb0v-tic-80-1.2.0 \
  /nix/store/8c5p6r0llk8w1zfnhb7ja8h9r1bv0qp4-janet-1.42.1 \
  /nix/store/4g8bd68dgh0x2fp5bfv4a37iq3lip5pd-jpm-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zz33alm7fqfsjkdi03pqdr3803ypfvsp-tic-80-1.2.0 \
  /nix/store/i08w3bw2spi2hbsl4jmr8r6rjanwqi2i-janet-1.42.1 \
  /nix/store/g3v6w97dq8y3wma95555dbsq5ziyzlf3-jpm-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- janet
- jpm
- tic-80

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- janet
- jpm
- tic-80

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- janet
- jpm
- tic-80
