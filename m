From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave-search-cli: 1.5.0 -> 1.8.0
Date: Fri, 23 Oct 2026 05:24:34 +0000
Message-ID: <557175.c6358075308@nixpkgs.nixlore.dev>
In-Reply-To: <557175@nixpkgs.nixlore.dev>
References: <557175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557175#issuecomment-6358075308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557175`
Commit: [`84b50e539f91b914b4c7dcc854a8ff54d4947e6a`](https://github.com/NixOS/nixpkgs/commit/84b50e539f91b914b4c7dcc854a8ff54d4947e6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84b50e539f91b914b4c7dcc854a8ff54d4947e6a..pull/557175/head))
Merge: [`6ca7b078379f72cb164efc8387f813fbbb84a46f`](https://github.com/NixOS/nixpkgs/commit/6ca7b078379f72cb164efc8387f813fbbb84a46f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39904955638/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbad5anliapv7ni75idz2l607vp3590r-brave-search-cli-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ik5q010rcxaamk32by0wcm70s3xdyg7-brave-search-cli-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave-search-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave-search-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- brave-search-cli
