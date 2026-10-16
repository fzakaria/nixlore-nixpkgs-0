From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Fri, 16 Oct 2026 07:47:02 +0000
Message-ID: <433911.c6210691923@nixpkgs.nixlore.dev>
In-Reply-To: <433911@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#issuecomment-6210691923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 433911`
Commit: [`8e93ca93ee12b10945cd5e6e3ab1f4f55b3cc2af`](https://github.com/NixOS/nixpkgs/commit/8e93ca93ee12b10945cd5e6e3ab1f4f55b3cc2af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e93ca93ee12b10945cd5e6e3ab1f4f55b3cc2af..pull/433911/head))
Merge: [`6af8b56285285ab14080ca19be1eeb9cafd35e01`](https://github.com/NixOS/nixpkgs/commit/6af8b56285285ab14080ca19be1eeb9cafd35e01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38868749486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wnc7w6rakhjadmfcz32yg4gdf27g27b-togo-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xgs32hlyg2gqni4lv0badi9js99qvf4-togo-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlw4fmplpc9pq1vy02ch92agcclgrmha-togo-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- togo
