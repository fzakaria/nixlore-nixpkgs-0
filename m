From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.33 -> 0.34
Date: Fri, 30 Oct 2026 23:49:58 +0000
Message-ID: <536202.c6535986901@nixpkgs.nixlore.dev>
In-Reply-To: <536202@nixpkgs.nixlore.dev>
References: <536202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536202#issuecomment-6535986901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 536202 --eval local`
Commit: [`309dcd7dd087f2e8b34c37e52e039a45ee647a78`](https://github.com/NixOS/nixpkgs/commit/309dcd7dd087f2e8b34c37e52e039a45ee647a78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/309dcd7dd087f2e8b34c37e52e039a45ee647a78..pull/536202/head))
Merge: [`2afbe08d6c87b8695876a28d00bf9aafa7e209cd`](https://github.com/NixOS/nixpkgs/commit/2afbe08d6c87b8695876a28d00bf9aafa7e209cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41143869280/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5cg0v4vk0qj6ixvvs4zvxj874wh4c7z2-vmctl-1.00 \
  /nix/store/3jalw8ysc2aw00jkd3bk48jcvf6lslzn-cloud-init-25.2-dist \
  /nix/store/42hj7bgcc8agpv0l95l17v8lpl6g26zv-seconlay-0-unstable-2026-10-22 \
  /nix/store/1z2gdgwmhbnh8chhd87993mwhgvz78xa-cloud-utils-0.34-guest \
  /nix/store/clvpq79n0yyshyg73m542m1bsvwjn1f4-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/c1ln418lmvn9fl22gyyz7yn6ckwlqafq-cloud-init-25.2 \
  /nix/store/jqy39p1vb955mja5j7w06cpdbfmaq0n8-cloud-utils-0.34
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6cdcfshb2kdfzb8lljwmbcjxhaawk40-seconlay-0-unstable-2026-10-22 \
  /nix/store/v39fisykbbwvch1d5gdl32h7q124k7jb-cloud-utils-0.34 \
  /nix/store/b3xhnqx47yx9v10csbvsw9iymzc2isal-cloud-init-25.2-dist \
  /nix/store/0vjyyjlf647ihyq5lqbry0z3xh82wzrs-cloud-init-25.2 \
  /nix/store/p0b4aa716095pr4bmk5xr1a4qpvv3k4z-zpool-auto-expand-partitions-0.1.1 \
  /nix/store/hvhw9b5b28srs1clrag6y6clsmxhnyf9-cloud-utils-0.34-guest \
  /nix/store/vzlrqxsx0439vzy4sa702bvhm138pi63-vmctl-1.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/brks711lmk1v9zlcpw8ypn4an3z651i2-cloud-utils-0.34 \
  /nix/store/03aklmaqbz54w0zilviz1s84nbbhb6g4-cloud-utils-0.34-guest
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cloud-utils
- seconlay
- zpool-auto-expand-partitions
- cloud-init
- vmctl

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cloud-utils
- seconlay
- zpool-auto-expand-partitions
- cloud-init
- vmctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloud-utils
