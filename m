From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-adapters: 1.24.5 -> 1.25.0
Date: Fri, 27 Nov 2026 05:33:47 +0000
Message-ID: <593489.c7210742026@nixpkgs.nixlore.dev>
In-Reply-To: <593489@nixpkgs.nixlore.dev>
References: <593489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593489#issuecomment-7210742026
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593489`
Commit: [`9d1f2a7c0b46016f3b093afbeb07e57fdfd4db61`](https://github.com/NixOS/nixpkgs/commit/9d1f2a7c0b46016f3b093afbeb07e57fdfd4db61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d1f2a7c0b46016f3b093afbeb07e57fdfd4db61..pull/593489/head))
Merge: [`2ca6a2ea0cbe7a17b931d0a42fbc8c18fea18c1e`](https://github.com/NixOS/nixpkgs/commit/2ca6a2ea0cbe7a17b931d0a42fbc8c18fea18c1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945869551/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6iccg9h6lxv6gpjzr6dp0nkc9d5pjgcy-python3.14-dbt-core-1.11.2-dist \
  /nix/store/6ccxaz856p4hacb3ha9vhlzfz6qb6nlx-python3.13-dbt-core-1.11.2-dist \
  /nix/store/hvqz32f7a6gmjzfwb4w3sfa6rbv4x3v2-python3.13-dbt-postgres-1.11.0 \
  /nix/store/f8l10dy8b6bqc3bxqhz6bxyq86jn950x-python3.14-dbt-postgres-1.11.0-dist \
  /nix/store/v2c002chmhf5l5ysr95dp66hkyyp2s9k-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/hpishikxgfjq5pymdyc832bk08rf0jdj-python3.14-dbt-redshift-1.11.2 \
  /nix/store/c8acfxi450lgvszi0wm4vs63hwvzsi1z-python3.13-dbt-adapters-1.24.6 \
  /nix/store/9d1y6h5pdgbgwbrbhsnd8m8qvnlpjv4n-python3.13-dbt-redshift-1.11.2 \
  /nix/store/h4nmsh68cx4wdbjp1gwi5jx2dqr2azja-python3.13-dbt-tests-adapter-1.20.0 \
  /nix/store/jcw0g9wyz8v8f1p0mcfr4ybykba7nkwq-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/i92dxyb01n9yicbawi8wgffnswig28wm-python3.13-dbt-core-1.11.2 \
  /nix/store/18fw5szybkh0i5lqj4bangb3lbf1x4q9-python3.14-dbt-adapters-1.24.6-dist \
  /nix/store/wlkv9pvyin5xb0cizvm1rbgipps56fj5-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/ilbf5550ilmd9kfi7xn0ay6yyjdgdw9i-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/ij79ky65cngwxx52cgndlsgf17z7c67k-python3.13-dbt-snowflake-1.12.0-dist \
  /nix/store/rhdv1x1hlj6v3g4k6iaqq9l792zq6v4a-python3.13-dbt-snowflake-1.12.0 \
  /nix/store/bzimng4s400z7ki85c9slg61rd8gb6y8-python3.14-dbt-snowflake-1.12.0 \
  /nix/store/qg88w6br74b4s16rn7z9xrgn4sq3qlci-python3.13-dbt-postgres-1.11.0-dist \
  /nix/store/4zxy1s5wm8imr6i0x0mgd9j5lckxlvsc-python3.13-dbt-adapters-1.24.6-dist \
  /nix/store/lla2cpi0ihpphxcsh7yzd1p7yl37hsf5-python3.14-dbt-postgres-1.11.0 \
  /nix/store/61fa0n2hyrw1j3bvn57cnsv4halsj8rj-python3.14-dbt-redshift-1.11.2-dist \
  /nix/store/b3xyi248z4avbyxkkjdcrp29m52z7iir-python3.13-dbt-redshift-1.11.2-dist \
  /nix/store/i8n59r0kh1zjl3sys88pjygr5cw824rx-python3.14-dbt-adapters-1.24.6 \
  /nix/store/q7yl8rl8k9w71b8casg29i2261x9vrq1-python3.14-dbt-core-1.11.2 \
  /nix/store/g4i1f4c7h5s19w634sahnvq9h2zg3s8p-python3.14-dbt-snowflake-1.12.0-dist \
  /nix/store/7r6fbd534l583apkxgv7w030zli10w0n-python3.14-dbt-tests-adapter-1.20.0 \
  /nix/store/6sqs644ms1f7hmbrg6ilbigxm8fxm58p-python3.14-dbt-core-1.11.2 \
  /nix/store/299jfk06pr5cq6yj4danmcs39mq51f88-python3.14-dbt-tests-adapter-1.20.0-dist \
  /nix/store/8hb3vlzngcdq9lmy3fhaws0dgp8n68xh-python3.13-dbt-tests-adapter-1.20.0-dist \
  /nix/store/cfr5mcx0xafys2dy21ppw6cm7jfqcvvq-python3.14-dbt-core-1.11.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ycvmmhj60vfqrqkwq9pq8kfrphsv26ng-python3.13-dbt-postgres-1.11.0-dist \
  /nix/store/9ak37gq39vgnhh3bh7fs09cdxa33zzrd-python3.14-dbt-core-1.11.2-dist \
  /nix/store/m9la0pkqj1g9smn0qq2rvhizzn95wmcn-python3.13-dbt-adapters-1.24.6 \
  /nix/store/r0kf6ls0ly9ikm9w1dqaxs3qk5wamyif-python3.14-dbt-redshift-1.11.2 \
  /nix/store/78xsyinbi4ga29wpqv488j0160p4fv6p-python3.14-dbt-snowflake-1.12.0 \
  /nix/store/m6ygpmg4n61c9cmizh81c3bk0bim0qaz-python3.13-dbt-redshift-1.11.2 \
  /nix/store/8m6hrd2dbsaawjckh9lc68xbfkk20jm7-python3.14-dbt-postgres-1.11.0-dist \
  /nix/store/9dgj5c837ag2kjfqgq8x7nfxkg7swrjb-python3.14-dbt-redshift-1.11.2-dist \
  /nix/store/cdgw1wvp9mgbaw7367ml66i0yy740akb-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/xh609s6xjv63gnd9301gy8yrh0gyx0m5-python3.13-dbt-core-1.11.2 \
  /nix/store/ypikfmn9g71dg1kwymfxgkq9cpjdn6sh-python3.14-dbt-tests-adapter-1.20.0-dist \
  /nix/store/vm48q2li8b9dfjw6qq40z2qr36b7d7h9-python3.14-dbt-core-1.11.2 \
  /nix/store/gcqcn418mm7wxyamifc118kh1nkr494n-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/82ivgmjxjq2ygaw8jgf62i98inhhxqp6-python3.13-dbt-snowflake-1.12.0 \
  /nix/store/danzbdw5k2jihzr8sind2syi2givgg43-python3.14-dbt-core-1.11.2 \
  /nix/store/bcgl6fhdb0q5jr8g4ahsalvcjm9zsc6l-python3.14-dbt-tests-adapter-1.20.0 \
  /nix/store/wn6zdh8341jc7dan00qvv6ljghz22g7p-python3.14-dbt-adapters-1.24.6 \
  /nix/store/bxzssj4q0f3s8msddlmdx7d833n4q5q7-python3.13-dbt-adapters-1.24.6-dist \
  /nix/store/1wyz8848awci1y6wr77q941zghw62hv2-python3.14-dbt-adapters-1.24.6-dist \
  /nix/store/ncig8nfsyizca82acwpgzl29dm75bb7n-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/p46857xmzwzy0bjhnbrq3cxl6kzdmpq4-python3.13-dbt-tests-adapter-1.20.0 \
  /nix/store/5am1bkvngsjli356gkijfw0sy7fnnvl8-python3.13-dbt-postgres-1.11.0 \
  /nix/store/38p02jm2rr3pap87jas9rvvpbazl2f54-python3.14-dbt-core-1.11.2-dist \
  /nix/store/rcb3dpn78kvwbbh81nyxhgzzj1p5314d-python3.14-dbt-postgres-1.11.0 \
  /nix/store/7hgr97hha6aq59vssdk31ww71f2badja-python3.14-dbt-snowflake-1.12.0-dist \
  /nix/store/lbvhczavgnzf1h238d8n8n3330bp0022-python3.13-dbt-redshift-1.11.2-dist \
  /nix/store/7vb8f0g3p1b32mgxp1rizi7sp808gczp-python3.13-dbt-core-1.11.2-dist \
  /nix/store/xpn49r1zxxq605m1i9l3rirlbr9f1zsh-python3.13-dbt-snowflake-1.12.0-dist \
  /nix/store/m6cp4ava27r3vh3f9d6zx9zmkylm1xc7-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/f45p8c3wl12y6nx2cy3kmbpqgv0qifhr-python3.13-dbt-tests-adapter-1.20.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acvk05n05slql6911wws9wmlaml4hy7j-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/6ggk02jbznjsnnz7whcpsvj4fxsf2ds3-python3.14-dbt-core-1.11.2 \
  /nix/store/q05h0f0ylgdck4bp3ac7zq8v56mmh8k2-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/n88qm0kjxj60wdgy83a79fz9msanb4z4-python3.14-dbt-snowflake-1.12.0 \
  /nix/store/gsdbdm32wszificp25vv049k19j49ydr-python3.13-dbt-snowflake-1.12.0 \
  /nix/store/3j7r2dgz4223yyq4am2ncac0240bgf0p-python3.13-dbt-tests-adapter-1.20.0-dist \
  /nix/store/9jxg6wp72rb2hrgf1wqfviscbp50pygd-python3.14-dbt-core-1.11.2-dist \
  /nix/store/kvmr9x82xq45dnacsqxh26s18ja08z41-python3.13-dbt-core-1.11.2 \
  /nix/store/5a8n4hid30sglq6kz7n39gsw2jyw5s0n-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/cfqfflckm0m2nk9ma4np751b9w8pchvv-python3.14-dbt-adapters-1.24.6 \
  /nix/store/5x9asqbad2a3vpn83xhqm39r94cpcvjf-python3.14-dbt-adapters-1.24.6-dist \
  /nix/store/1iv8d0q4n3g28797az5hwrh62r01s998-python3.14-dbt-snowflake-1.12.0-dist \
  /nix/store/azgw8swqzshzlr0wspmly1lkpk3vlqlx-python3.13-dbt-tests-adapter-1.20.0 \
  /nix/store/ss3vz3b3qliy15qv1sxwqkgs07fas2p2-python3.13-dbt-snowflake-1.12.0-dist \
  /nix/store/ifik1591n12v9z1gp7nn4yxcmb09jbg2-python3.13-dbt-adapters-1.24.6 \
  /nix/store/w89rrzyc2nkng6ipf30f15hzgj33gb6w-python3.14-dbt-tests-adapter-1.20.0-dist \
  /nix/store/69q566msr3xw8r2wx314vzdc7lv1g52n-python3.14-dbt-core-1.11.2 \
  /nix/store/mj613n1qif5kzzvbj0qdaw8mq939pjkg-python3.13-dbt-adapters-1.24.6-dist \
  /nix/store/6q6piq21xxw6iihmy67fiqc07h2nh5qf-python3.14-dbt-tests-adapter-1.20.0 \
  /nix/store/fr6qms1lsy0x4jrdqp56w759as3yr6zq-python3.13-dbt-core-1.11.2-dist \
  /nix/store/jfykgvwr3ii4dg7vjz6l4khf77afy36v-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/jh53i9wj86wgk33dy8x0k7jnwc6qs621-python3.14-dbt-core-1.11.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-core
- dbt
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-tests-adapter
- python314Packages.dbt-adapters
- python314Packages.dbt-bigquery
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python313Packages.dbt-bigquery
- python314Packages.dbt-redshift
- python314Packages.dbt-tests-adapter
- python314Packages.dbt-snowflake
- python313Packages.dbt-snowflake

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-core
- dbt
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-tests-adapter
- python314Packages.dbt-adapters
- python314Packages.dbt-bigquery
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python313Packages.dbt-bigquery
- python314Packages.dbt-redshift
- python314Packages.dbt-tests-adapter
- python314Packages.dbt-snowflake
- python313Packages.dbt-snowflake

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- dbt
- python313Packages.dbt-adapters
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-snowflake
- python313Packages.dbt-tests-adapter
- python314Packages.dbt-adapters
- python314Packages.dbt-bigquery
- python314Packages.dbt-core
- python314Packages.dbt-snowflake
- python314Packages.dbt-tests-adapter
