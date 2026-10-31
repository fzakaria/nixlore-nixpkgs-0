From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 9.7.0 -> 26.10.0
Date: Sat, 31 Oct 2026 06:30:41 +0000
Message-ID: <547361.c6540106931@nixpkgs.nixlore.dev>
In-Reply-To: <547361@nixpkgs.nixlore.dev>
References: <547361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547361#issuecomment-6540106931
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 547361`
Commit: [`6fb4d3f9258d2fb579e8b8ffcefd2d884dce5b96`](https://github.com/NixOS/nixpkgs/commit/6fb4d3f9258d2fb579e8b8ffcefd2d884dce5b96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fb4d3f9258d2fb579e8b8ffcefd2d884dce5b96..pull/547361/head))
Merge: [`54345a377dcb918bb6e0ef22fd5a17d00b0714e6`](https://github.com/NixOS/nixpkgs/commit/54345a377dcb918bb6e0ef22fd5a17d00b0714e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41176331285/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk3isl1gv50iwnpmjv49p5xwlr7ss6ww-mysql-connector-java-26.10.0 \
  /nix/store/v00qkh5b7l63aiamzpi3q1ps4grk8sfn-apache-druid-37.0.0 \
  /nix/store/vpv67sxqqhbsfibvysx8fz2xs9v934qm-tomcat-mysql-jdbc-26.10.0 \
  /nix/store/l9f4d64fmn45hyqcpdgd9q5aj4x2bxwd-liquibase-5.0.4 \
  /nix/store/rqjbgsfffjbv83gry11gipnrphxkhc1i-squirrel-sql-5.1.0 \
  /nix/store/3jds4r6gjpd3paizf64yilaa7kv1ffmc-jboss-mysql-jdbc-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2jzqi1fladz722ylpm483lxvczprc6c-squirrel-sql-5.1.0 \
  /nix/store/rdap0i4bx360ygbc6vw02l1nx74zzj77-mysql-connector-java-26.10.0 \
  /nix/store/hr4243gyp5fmsy5zwxgq46ajsl0l9qvw-tomcat-mysql-jdbc-26.10.0 \
  /nix/store/n5c6l8lkqrli75dyqz8y7l9fk94k1gkj-apache-druid-37.0.0 \
  /nix/store/pd8xwp1zinlczlqbhyprk6yr4ijsbsvj-liquibase-5.0.4 \
  /nix/store/zng8c4f0rwg9md9nlbp1kgdxbc3r13c2-jboss-mysql-jdbc-26.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gwbdwr7dfl6ycqnwyzbsh3babqng4k2-mysql-connector-java-26.10.0 \
  /nix/store/1ary08cbwkq9qlgk12q04qmq972qqzx5-apache-druid-37.0.0 \
  /nix/store/chzs64vagl069ycb71i48r35nr4nbvhy-tomcat-mysql-jdbc-26.10.0 \
  /nix/store/xn9jd60n90piysiyg8640rmb6kpgpjpm-liquibase-5.0.4 \
  /nix/store/2rv0vnb8z9np2k14zlg3j51x4q3rzfiw-jboss-mysql-jdbc-26.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- jboss_mysql_jdbc
- druid
- mysql_jdbc
- tomcat_mysql_jdbc
- squirrel-sql
- liquibase

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- jboss_mysql_jdbc
- mysql_jdbc
- druid
- tomcat_mysql_jdbc
- liquibase
- squirrel-sql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- druid
- jboss_mysql_jdbc
- liquibase
- mysql_jdbc
- tomcat_mysql_jdbc
