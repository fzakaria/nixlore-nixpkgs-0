From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_uuidv7: 1.7.0 -> 1.8.0
Date: Fri, 27 Nov 2026 04:31:46 +0000
Message-ID: <593776.c7209869677@nixpkgs.nixlore.dev>
In-Reply-To: <593776@nixpkgs.nixlore.dev>
References: <593776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593776#issuecomment-7209869677
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593776`
Commit: [`419d564fa7d74d1438289c08f1f8262586115f97`](https://github.com/NixOS/nixpkgs/commit/419d564fa7d74d1438289c08f1f8262586115f97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/419d564fa7d74d1438289c08f1f8262586115f97..pull/593776/head))
Merge: [`2334f953e49d4185daf0897398a3464c5d1f4424`](https://github.com/NixOS/nixpkgs/commit/2334f953e49d4185daf0897398a3464c5d1f4424)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45940062375/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z33qsq1n5zsva7mrj1k1150nj89gc4d9-pg_uuidv7-1.8.0 \
  /nix/store/8sqij7al2wsxf5d4rxdgc6bdgpxx93yy-pg_uuidv7-1.8.0 \
  /nix/store/891nnngyjmzxvzn36zd2prca833aw8kv-pg_uuidv7-1.8.0 \
  /nix/store/lgx573ryv43c4lkwm444x6jpa4ppdbbc-pg_uuidv7-1.8.0 \
  /nix/store/s46dhjz37iiq6h4p0gca00gfw6yvlxd2-pg_uuidv7-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nbyc8r22xvwxlns7lknn0n2hk0zgx1h-pg_uuidv7-1.8.0 \
  /nix/store/afr9x5zqlggzskhmvj89k8c11m0fprhr-pg_uuidv7-1.8.0 \
  /nix/store/dnxylj7hsg7m13ipcfa8x27wdhhzfl0p-pg_uuidv7-1.8.0 \
  /nix/store/z9y8d9mniayjmdpghvam0d8rb04nprfq-pg_uuidv7-1.8.0 \
  /nix/store/4wz223z1qxr0k6db5kw9v97w2129wvr6-pg_uuidv7-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85pnkl8rry8bigw6p1ic54mp02svinvv-pg_uuidv7-1.8.0 \
  /nix/store/9064f16r6cbvplf5cgxnna12zwk41fm7-pg_uuidv7-1.8.0 \
  /nix/store/j8my47glmjjq7vs36qi54ijma5zx7ngq-pg_uuidv7-1.8.0 \
  /nix/store/h8i19jm6dz1kgd6gbv6lwrfny13mjxhm-pg_uuidv7-1.8.0 \
  /nix/store/lk6nfb6kh75mkrhl6rq66cxzg6yykp26-pg_uuidv7-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- postgresql16Packages.pg_uuidv7
- postgresqlPackages.pg_uuidv7 (postgresql18Packages.pg_uuidv7)
- postgresql19Packages.pg_uuidv7
- postgresql17Packages.pg_uuidv7
- postgresql15Packages.pg_uuidv7

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- postgresql15Packages.pg_uuidv7
- postgresqlPackages.pg_uuidv7 (postgresql18Packages.pg_uuidv7)
- postgresql19Packages.pg_uuidv7
- postgresql16Packages.pg_uuidv7
- postgresql17Packages.pg_uuidv7

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- postgresql15Packages.pg_uuidv7
- postgresql16Packages.pg_uuidv7
- postgresql17Packages.pg_uuidv7
- postgresqlPackages.pg_uuidv7 (postgresql18Packages.pg_uuidv7)
- postgresql19Packages.pg_uuidv7
