From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdbscan: 0.8.41 -> 0.8.44
Date: Sat, 31 Oct 2026 03:30:10 +0000
Message-ID: <526159.c6538429701@nixpkgs.nixlore.dev>
In-Reply-To: <526159@nixpkgs.nixlore.dev>
References: <526159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526159#issuecomment-6538429701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 526159 --eval local`
Commit: [`ad5020f54c7877ce0286fcfe443be04af4933b97`](https://github.com/NixOS/nixpkgs/commit/ad5020f54c7877ce0286fcfe443be04af4933b97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad5020f54c7877ce0286fcfe443be04af4933b97..pull/526159/head))
Merge: [`e249b9354b166707d811720f604ae3c4a6cbe858`](https://github.com/NixOS/nixpkgs/commit/e249b9354b166707d811720f604ae3c4a6cbe858)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41158058743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j048k0aq75lmzbd9fb8r850v7h7lvi6-python3.13-hdbscan-0.8.44-dist \
  /nix/store/lg5yibhj3hnyb6rw0cqmvgjzlwinzsmp-python3.13-hdbscan-0.8.44 \
  /nix/store/j6y5xyx573a42srx9l42yfjad1zik0zd-python3.14-hdbscan-0.8.44-dist \
  /nix/store/g1w32n7v5cwlr27kj9q8nisjc321caf7-python3.14-hdbscan-0.8.44
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxa26sb4jw3vxr4pdslhhq9xkn1lai10-python3.13-hdbscan-0.8.44-dist \
  /nix/store/lb4q82ck4lqir9pb1364gy0a7aj989lq-python3.13-hdbscan-0.8.44 \
  /nix/store/m0zlwqkqf0amr4x1dc7iwk3x9ivfri5z-python3.14-hdbscan-0.8.44 \
  /nix/store/fdwk13rngl3mbjdrq9gshsbzdss0ain5-python3.14-hdbscan-0.8.44-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6dinl37b6hjvgyki4z7djw18p7bhvmk-python3.13-hdbscan-0.8.44-dist \
  /nix/store/3qnc5kv1xfdj0qzn2rhbi7nzr43w05wd-python3.13-hdbscan-0.8.44 \
  /nix/store/qzqf507461524547qiwih2bzw5y2l92m-python3.14-hdbscan-0.8.44-dist \
  /nix/store/wy0saxql179iiz59cnawgwayi4b1xg40-python3.14-hdbscan-0.8.44
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.hdbscan
- python313Packages.hdbscan

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.hdbscan
- python313Packages.hdbscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.hdbscan
- python314Packages.hdbscan
