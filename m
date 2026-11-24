From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: 5.7.0 -> 5.7.1
Date: Tue, 24 Nov 2026 07:47:20 +0000
Message-ID: <591829.c7125372166@nixpkgs.nixlore.dev>
In-Reply-To: <591829@nixpkgs.nixlore.dev>
References: <591829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591829#issuecomment-7125372166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591829`
Commit: [`e8fac48f6e34821413bf9e1dc799db6afbdc9d18`](https://github.com/NixOS/nixpkgs/commit/e8fac48f6e34821413bf9e1dc799db6afbdc9d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8fac48f6e34821413bf9e1dc799db6afbdc9d18..pull/591829/head))
Merge: [`a6bb486ae20d426399d7f6ce64fe9d439047773a`](https://github.com/NixOS/nixpkgs/commit/a6bb486ae20d426399d7f6ce64fe9d439047773a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45349561444/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9767qx6j160sdf7c2vd2md793bj8jap-keystore-explorer-5.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kspykn9mjkns4x6i76wpp87qm8ymg9c2-keystore-explorer-5.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/65pqmlv7qirb7g92cn40v9vfr0hxjimr-keystore-explorer-5.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keystore-explorer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keystore-explorer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- keystore-explorer
