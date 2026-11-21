From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb: 2.32.0 -> 2.32.1
Date: Sat, 21 Nov 2026 21:45:06 +0000
Message-ID: <591473.c7069694071@nixpkgs.nixlore.dev>
In-Reply-To: <591473@nixpkgs.nixlore.dev>
References: <591473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591473#issuecomment-7069694071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591473`
Commit: [`f203008c0f47758b14606b4215b43c7e1326e776`](https://github.com/NixOS/nixpkgs/commit/f203008c0f47758b14606b4215b43c7e1326e776) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f203008c0f47758b14606b4215b43c7e1326e776..pull/591473/head))
Merge: [`3d6a63958e2226c598655f2a0e6b75d2463d2290`](https://github.com/NixOS/nixpkgs/commit/3d6a63958e2226c598655f2a0e6b75d2463d2290)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952337995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iamvd3yr6xlgdjf4v8hvcnvfn1bq2njz-timescaledb-2.32.1 \
  /nix/store/s3cnsazzsjnjajlifxcsp7dh1g4g6cc7-timescaledb-apache-2.32.1 \
  /nix/store/4arz3mmm2mza5mqijywf04w7f5x4fqhd-timescaledb-2.32.1 \
  /nix/store/v4rnmas84cryzz22s9qnxs14dzilpfws-timescaledb-apache-2.32.1 \
  /nix/store/axiz1ij7yg7hhfkwkbzhdhf4h0vrvsil-timescaledb-2.32.1 \
  /nix/store/mfyvq8ad2x18rsqx8qzway4bhy85g3v0-timescaledb-apache-2.32.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3r25j4qmx2a97jmiscyjq58h97j2nm6g-timescaledb-2.32.1 \
  /nix/store/zgmpg7rpnyk9kzvppg53a10iaggcyib9-timescaledb-2.32.1 \
  /nix/store/888sbyqxn2196593jy13njv0gh10lryw-timescaledb-apache-2.32.1 \
  /nix/store/lniiq5h1ls6dvi6l6syx21lycx89l7hn-timescaledb-2.32.1 \
  /nix/store/y8awjfw8ihnf2wcs4zc7hggnxbyii1g8-timescaledb-apache-2.32.1 \
  /nix/store/028fw7l9kskc0j23l3hj7gfsdkrh9vyc-timescaledb-apache-2.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4bli3y71g20j5i1mr5y6bwf248d9cr5-timescaledb-apache-2.32.1 \
  /nix/store/hhn7amqpjn9cm3hhf4b6sh1l5cwbrihn-timescaledb-apache-2.32.1 \
  /nix/store/vpza94iby0afv1madanqbfqm9s52z068-timescaledb-apache-2.32.1 \
  /nix/store/4wfd582d94g1lycvd75bvmdpdg278yzn-timescaledb-2.32.1 \
  /nix/store/0asfcak367n8mic1xqb8wqvzzfyajjc1-timescaledb-2.32.1 \
  /nix/store/pnyc6bg2a99zhq3865qqnvs5p5cccvj9-timescaledb-2.32.1
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb
- postgresql17Packages.timescaledb-apache
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresql17Packages.timescaledb
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb-apache
- postgresql17Packages.timescaledb
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
- postgresql16Packages.timescaledb
- postgresql17Packages.timescaledb-apache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
