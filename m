From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-math: 9.1.0 -> 9.3.0
Date: Sun, 22 Nov 2026 08:17:42 +0000
Message-ID: <591483.c7076430570@nixpkgs.nixlore.dev>
In-Reply-To: <591483@nixpkgs.nixlore.dev>
References: <591483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591483#issuecomment-7076430570
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591483`
Commit: [`cd58bff3aa4537bbe028ecdd156a880a16b7b446`](https://github.com/NixOS/nixpkgs/commit/cd58bff3aa4537bbe028ecdd156a880a16b7b446) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd58bff3aa4537bbe028ecdd156a880a16b7b446..pull/591483/head))
Merge: [`8eb541fe9414208c2826cb75e5b57b85e74e3765`](https://github.com/NixOS/nixpkgs/commit/8eb541fe9414208c2826cb75e5b57b85e74e3765)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001666486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixp9yyhrgiif5bhnbwx0jfdwvgz3xnnv-gz-math-9.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z163y8s3qj22in3qjwl0cvl4jqf2idz9-gz-math-9.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gz-math (python313Packages.gz-math, python314Packages.gz-math)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gz-math (python314Packages.gz-math, python313Packages.gz-math)
