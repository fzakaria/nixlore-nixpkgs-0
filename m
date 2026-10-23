From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 9.7.0 -> 26.10.0
Date: Fri, 23 Oct 2026 15:47:33 +0000
Message-ID: <547361.c6368841027@nixpkgs.nixlore.dev>
In-Reply-To: <547361@nixpkgs.nixlore.dev>
References: <547361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547361#issuecomment-6368841027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547361`
Commit: [`e448efe57790148d1f4d19abe0a64b320635ac22`](https://github.com/NixOS/nixpkgs/commit/e448efe57790148d1f4d19abe0a64b320635ac22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e448efe57790148d1f4d19abe0a64b320635ac22..pull/547361/head))
Merge: [`93efb7552d0202d58572ba5e6dc8339354d56720`](https://github.com/NixOS/nixpkgs/commit/93efb7552d0202d58572ba5e6dc8339354d56720)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39973230980/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmjxysnpgf6yxw02d3xdn1nalwh4idmg-squirrel-sql-5.1.0 \
  /nix/store/l5yqqww95niy7wkmz10kc5qgdbcb2s26-apache-druid-37.0.0 \
  /nix/store/1kb857m125nv568ld82qvhqflz7vxs8c-jboss-mysql-jdbc-26.7.0 \
  /nix/store/vk9lbdqx73608jan9v8jr0qzhw113wmn-liquibase-5.0.4 \
  /nix/store/d77dkq8v0h3ylxb506q3737im5096pc5-tomcat-mysql-jdbc-26.7.0 \
  /nix/store/mhs7hipvnvrvns530wkllsg6wq718qw8-mysql-connector-java-26.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6xvrkavca9x5f2p89gqkny132pm9kha-jboss-mysql-jdbc-26.7.0 \
  /nix/store/yjss3nwip7dn1z9cyka2xpmksp5gryky-liquibase-5.0.4 \
  /nix/store/bwh6brjwd6pk6ndg45iacb2xjchfm88h-mysql-connector-java-26.7.0 \
  /nix/store/xk56x0m29ymdb5lci2cb1g8wc1r9vkxk-tomcat-mysql-jdbc-26.7.0 \
  /nix/store/wm5v422l3fa47622qfmihmvf75rjrpb3-apache-druid-37.0.0 \
  /nix/store/rv1f615irzijrr51knczv1gcdvb34984-squirrel-sql-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crpcyaqvaiys41sz3sdzvi42v58ikyqk-mysql-connector-java-26.7.0 \
  /nix/store/n3h18gi6fzsy6bgy2jpch6pbdzfk0sfz-apache-druid-37.0.0 \
  /nix/store/a8yni7i33vgr265wx0342b6psxjdr89s-tomcat-mysql-jdbc-26.7.0 \
  /nix/store/apn3frgzgw1rj5fg14zpfflh3pd84gxq-liquibase-5.0.4 \
  /nix/store/q8crqkglz5waqpb8zmcpwibd0rpbc7zq-jboss-mysql-jdbc-26.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- druid
- mysql_jdbc
- jboss_mysql_jdbc
- tomcat_mysql_jdbc
- liquibase
- squirrel-sql

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- druid
- mysql_jdbc
- jboss_mysql_jdbc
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
