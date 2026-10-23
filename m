From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.logbook: 1.9.2 -> 1.10.1
Date: Fri, 23 Oct 2026 12:44:53 +0000
Message-ID: <551098.c6365175955@nixpkgs.nixlore.dev>
In-Reply-To: <551098@nixpkgs.nixlore.dev>
References: <551098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551098#issuecomment-6365175955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551098`
Commit: [`50fb6605e4caeca17a95510546cd196f6e919059`](https://github.com/NixOS/nixpkgs/commit/50fb6605e4caeca17a95510546cd196f6e919059) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50fb6605e4caeca17a95510546cd196f6e919059..pull/551098/head))
Merge: [`358f696a0209eb32e8e16671195102284d8f86d6`](https://github.com/NixOS/nixpkgs/commit/358f696a0209eb32e8e16671195102284d8f86d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39954728878/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1sdrl670q4mvjv7krvli42as63zsgf0n-python3.14-elastic-apm-6.26.2-dist \
  /nix/store/vr1w80fja34clx6gj462swi20shhjdqh-pantalaimon-0.10.6-dist \
  /nix/store/q9j8bz7w7rc8sjbfnjlrllzxf1jgkkq1-python3.14-logbook-1.10.1 \
  /nix/store/5cb0b7w38bc5wkhrpnrcv7s48h85smn4-python3.13-elastic-apm-6.26.2 \
  /nix/store/5rc6lyzc8cxgj5hbjfbg8650qcbh2pb9-python3.13-logbook-1.10.1-dist \
  /nix/store/iwn5rn4fxil87nvvvlzzsarypxmgvmzx-python3.14-logbook-1.10.1-dist \
  /nix/store/5ksyjq850g612y7laxrnvh2mm0hmas2f-pyfa-2.69.2 \
  /nix/store/68cxwhggkmvp8k0vy3bm004n5g6bcrbc-python3.13-elastic-apm-6.26.2-dist \
  /nix/store/408akk9bkzhrk1vrvxcylfqcnp61gr6z-cobang-2.8.0 \
  /nix/store/r9ccj9sx27p51lzncdi4wn9wsfmnf8x9-python3.14-elastic-apm-6.26.2 \
  /nix/store/5v0rl9dr1ilkx75cvfsk33gs828hb5mr-python3.13-logbook-1.10.1 \
  /nix/store/a45zz4yljfzz2d5bp73mddq02nlary44-pantalaimon-0.10.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4vc3jzh3klydprscl2nyd64c03wczl0-python3.14-elastic-apm-6.26.2-dist \
  /nix/store/09is3ppfihdmarlhwf5q6m1ikg3j62cd-cobang-2.8.0 \
  /nix/store/5hj2c6vrmyrcb2bzkrs77icf1frxz7jy-python3.13-elastic-apm-6.26.2 \
  /nix/store/j7pl4591d9nmlsrwbljwczpi28kwfb2f-pantalaimon-0.10.6 \
  /nix/store/548ffgvnhp4fa1y38z6svq6qffdjlv30-python3.13-elastic-apm-6.26.2-dist \
  /nix/store/ls85gkjd3cj7ijxrbv29ayba0q1vjrs0-python3.13-logbook-1.10.1 \
  /nix/store/vz1j1frrvkznssrq3bvznhp4w0vqr649-pantalaimon-0.10.6-dist \
  /nix/store/rg2v8ivlkxi2v3l6n4sf9m91mjvwkdgq-python3.14-logbook-1.10.1 \
  /nix/store/2vn8i8s5ajn1m75p2by5c1nqn0ykay9n-python3.14-elastic-apm-6.26.2 \
  /nix/store/3lychs24rqgd19a74az4z7q8nacpy0jn-python3.14-logbook-1.10.1-dist \
  /nix/store/r78vsrk1a1v12pkag8p3p729ddhnkqxy-python3.13-logbook-1.10.1-dist \
  /nix/store/fcrajvs86j5d6xyfn2ksq8000345n2j7-pyfa-2.69.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55z4b2crqrkiaql8f1m6zfzi5fkks6ac-pantalaimon-0.10.6-dist \
  /nix/store/njwamfacxj6i9dqhx56dpa6012wl84bq-python3.13-logbook-1.10.1-dist \
  /nix/store/hri5c2agq5hmlj1vkdsx5xdgijpxlicn-python3.14-logbook-1.10.1-dist \
  /nix/store/0b9m405q146b2f7lrm883max40v4nybq-python3.13-logbook-1.10.1 \
  /nix/store/lsvfr533dyaw4wblm3v6y1iqpzf7q3di-pantalaimon-0.10.6 \
  /nix/store/m1hjss70q6w0ndldwpgqfvm6lz1hwc6s-python3.14-logbook-1.10.1
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- pantalaimon
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

  :white_check_mark: 7 packages built:

- pantalaimon-headless
- pyfa
- cobang
- python313Packages.logbook
- python314Packages.logbook
- python314Packages.elastic-apm
- python313Packages.elastic-apm

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- pantalaimon
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 7 packages built:

- pantalaimon-headless
- python313Packages.elastic-apm
- python313Packages.logbook
- python314Packages.elastic-apm
- python314Packages.logbook
- pyfa
- cobang

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- pantalaimon
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python313Packages.elastic-apm
- python314Packages.elastic-apm

  :white_check_mark: 3 packages built:

- pantalaimon-headless
- python313Packages.logbook
- python314Packages.logbook
