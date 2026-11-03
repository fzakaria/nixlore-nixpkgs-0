From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.std-uritemplate: 2.0.12 -> 2.0.13
Date: Tue, 03 Nov 2026 05:13:10 +0000
Message-ID: <582447.c6596026819@nixpkgs.nixlore.dev>
In-Reply-To: <582447@nixpkgs.nixlore.dev>
References: <582447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582447#issuecomment-6596026819
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582447`
Commit: [`e2d74ba55122115a00f62f9212dae302943794e3`](https://github.com/NixOS/nixpkgs/commit/e2d74ba55122115a00f62f9212dae302943794e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2d74ba55122115a00f62f9212dae302943794e3..pull/582447/head))
Merge: [`62b1154ff8e6f96c3072e45baf6092d0c5d2a6d8`](https://github.com/NixOS/nixpkgs/commit/62b1154ff8e6f96c3072e45baf6092d0c5d2a6d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576451997/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpwmjb0fnknckivjy05jnknpl8chr430-python3.14-parsedmarc-11.0.4 \
  /nix/store/lcv9w1wap822v6gw1n374kjh6h6lqfkd-python3.13-std-uritemplate-2.0.13 \
  /nix/store/wvlpgqbbdxxcp21mzrlnq9adcggi7n6n-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/hllk9zmwzpw1d4hvwf4yl9jq21n4y7gw-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/bw91sk6a2g7z6y0jyvfx27jbn4wm1d7k-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/0dbjfif075wzbk6pdp80k0yf1ksdgg1k-python3.14-mailsuite-2.3.2-dist \
  /nix/store/gf9pl7z1lvbz01v4y3pz1xmql5lzhrfw-scoutsuite-5.14.0-dist \
  /nix/store/nkjcnazzy3acbdjsjwam6vbfa53nlyfq-python3.14-std-uritemplate-2.0.13-dist \
  /nix/store/8jac74hvpd9rddvhy2qca8vlx5n7ck66-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/i4gbdqgk50sa04mwvf30gfbi3zj52a51-python3.14-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/aazxp9hycrsxjq9hvz8911kpn06iddf6-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/jcs1klfma5vc3n6kr7b9jbnz2rrzj7pf-python3.14-microsoft-kiota-abstractions-1.16.0-dist \
  /nix/store/k84icvznmnbahzlz2g9gq64v4r5vchmw-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/b985g3y8crbpdrv128gz8bw9iqb18f6h-python3.13-mailsuite-2.3.2 \
  /nix/store/aw53zd7cc4x76mfj26sys26q1h4yzm3q-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/ryv8nzxc19na045bxiisklf8sf1z1w0b-python3.13-parsedmarc-11.0.4 \
  /nix/store/3lsyzl6vnqn2xva3m523z7a66jh7hl22-prowler-5.47.0 \
  /nix/store/ia4d6lzzljf9bnv5yp3rkhxjgxybdh6y-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/7swiwp9gr03dv6yp6xd9si3dw95c2va6-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/ixf71hywjcnidc3ygskadf0y80hmys01-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/v6lm9vcivl5kkj9hzjsxshpdfhxsgfwm-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/gpfaxk52bxgp0qimjn7dlja3ys0a64vc-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/qsvqb6643wyf6dl33yf3rvjg5pzlzyyf-python3.13-msgraph-core-1.5.2 \
  /nix/store/d9zn02cb28kinavz33wc0ri5gajw8zxy-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/n3mpzi418nqdayg9ks67gqyzz96414rq-python3.13-mailsuite-2.3.2-dist \
  /nix/store/vga8d5rny7y3001p8n0747ambkx5brgh-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/9q8b8zvgdbry2d56flka50yy4mvk11s0-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/ywq6ck7rlnvag1p36waazhs1kcmcfxxl-python3.14-msgraph-core-1.5.2 \
  /nix/store/03gmirawkhc0am7n3bbh95x8r5bb8sv0-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/knnz3qkmzvq4if4zly1gli7pkxmbz6mz-python3.14-parsedmarc-11.0.4 \
  /nix/store/2hcdws4kh3kirdds0pf3bfslzxvss710-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/nwbfdwjnygy18zaspybncy6ygi72m8m9-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/s27bdssiilg0ibv508lwizp75agzsyxq-python3.13-microsoft-kiota-abstractions-1.16.0-dist \
  /nix/store/zf5nz9qc0r9ccc3bilayaw0ifwdvyxqc-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/9dmd8m0z9vjyxsj4s2iczb4qsh1g8a2s-prowler-5.47.0-dist \
  /nix/store/hm18amff6r890kl5vrr63yk40q24s7i6-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/qhfxy6gd620hqv8fhwbyc95jfr3ybk7a-python3.13-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/r0qfg0p39bzy1idwhrnnqlrpfh9dblb9-python3.14-msgraph-core-1.5.2-dist \
  /nix/store/5wvazij7lzjnjf86ya3rhqwk8hp8xvfr-authentik-2026.5.6 \
  /nix/store/8y5zh18kkh8gb3shdbi8689mffaplx0j-python3.13-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/7hgy61j2zfsdhnzmxc63fnv7pdgb7xl2-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/rwz014kqi8b0s39snwpx9a6wxg6r9hk9-python3.13-msgraph-core-1.5.2-dist \
  /nix/store/sjif0xqvqgj53367hbrs8ii5gqx18jdn-python3.14-std-uritemplate-2.0.13 \
  /nix/store/klwiii84b3f954j7fb0hhbs7706ywk0q-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/xhw0grqg7ca7qr8ygni1mfh9vhbdz8j8-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/j63pjs6zinbr6m53skif5vvbv8l17503-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/ggpiv7as759clj6srhfhj3g6gr243h3n-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/dm4rncl11vvvmp9jmagqvw87f3ml1bjr-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/34vjk2y20mvdc8dm3fsav07318awand4-scoutsuite-5.14.0 \
  /nix/store/lgl9jxfgzlisr4gabpmz6gbighddis4s-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/awdldz6raxz7i9cpqq23br537dwrgqdh-python3.13-std-uritemplate-2.0.13-dist \
  /nix/store/yryzbyr5vj5mflwcc65x71cj0qsyx6zx-python3.14-mailsuite-2.3.2 \
  /nix/store/9d23c33yckb95n7ryzfkw8bh9aipfd1r-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/y2bkh32wyjqa1d2whqranrd55db22gns-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/fklx1a18f47fcylm7fgy1jhrzvhpsf5i-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/46rnnmaznnn1zrrkggmg0rdz7gk0r7yg-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/2vlg6zvlgdjh8ji1s2ddxq7gk985wyn6-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/nbgp3n31h9xwv78hcpp19xi7rhsja2ch-python3.14-microsoft-kiota-serialization-json-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vh74d9mgjr0wklwffdld70mi5y4vjd18-python3.13-parsedmarc-11.0.4 \
  /nix/store/d900f7v14c9a1qd0kj3sjd4asqb07129-python3.14-std-uritemplate-2.0.13 \
  /nix/store/nnjplqk1z9a5p7i6ym8fd5zzga872wix-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/y9bajdxk94nsfpfs2869iqmfb440q82z-prowler-5.47.0 \
  /nix/store/0akg3zx9y964rri0svpr4vrmwlhq8794-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/98700x84s59935gwai91mbn1k2jzjpns-prowler-5.47.0-dist \
  /nix/store/wjml14rzgkyq0gldsgczfkclv8ddlp6b-python3.13-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/bq13bn8c1ra6yw6hinyr47hmfss2v98z-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/jp2mpbclhx6kks2qm0dg1jcz8xc6vskv-python3.14-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/ncr7nv2kbnkry8s510a54cgyysylky01-python3.14-mailsuite-2.3.2-dist \
  /nix/store/vkfa19w9sn68a04cj3n3gwkljllwz06b-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/bk8fkznmcckfrszkyjv2ajncv4d2q5n2-authentik-2026.5.6 \
  /nix/store/l8rd7q7yfw2g5l6njhmqg1yj7mnfz509-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/7vzdjn6kaqj53ajvc80sr742h105l7zp-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/0xs9rcavrm3k0zpcq98jsz26mqdm5nk1-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/mvm5nr0kk4h8cld3rhwz003i0lr5qifr-python3.14-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/jqls68gy95bgkk0sd309qp7kglb79059-python3.14-parsedmarc-11.0.4 \
  /nix/store/957kb2zwmvglac3di38356l78ifvkag2-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/w7rc52kxca8azrc0cpk06i3w574vgjkx-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/cvs4vcv6sdwvc8iwsjcxgx7aqk8r0zzw-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/vq1wyfxcp01dbxy1lgnlxny5v5v11ilb-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/58zc688f18iw93ih3d5xfs04245xifff-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/a8mc1x2mh3mirakyrd8am56g1fgdza8n-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/rpv3biz3q7cqpjs67sgkmfpi0n79k9i6-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/0b15zry1wm5vc18n2abmk3db00x2hjnn-python3.13-std-uritemplate-2.0.13-dist \
  /nix/store/5api0s4aw9z6pf6zrl9fx6jpw9fsjv4v-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/fpxj8hm3pl5x3ca7fdpbvvrbk7vnsa0x-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/3q2ywska38wq7bsy6xw9wzzrff1zdycj-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/bwla9sqafl87mqxv9px9gh65af5n6mp7-scoutsuite-5.14.0 \
  /nix/store/k0vv67f1raqfrc1n5fdaasrpvvrmba6f-python3.13-std-uritemplate-2.0.13 \
  /nix/store/4ir3wl70qw726g6pp3pbhr6pqzx6lmzk-python3.13-msgraph-core-1.5.2-dist \
  /nix/store/xccj92k6zs3mzfwl9wsn0wj5hp5cafdq-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/xqjk4c7k6b7lrqinixwbn19fghwfk1xa-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/yp35qjqvrdz8mihvdyyw7hxymqjsgc9b-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/7dmif9dpjwm7iqfwz83491apm90ns5gc-python3.14-msgraph-core-1.5.2-dist \
  /nix/store/daic39nrvzhnmig06dzcxaxz268c5z09-python3.14-mailsuite-2.3.2 \
  /nix/store/i403sgl2w4d3v9dl201560wzsdfr72fs-python3.14-parsedmarc-11.0.4 \
  /nix/store/mxln48dsxwd8fxdywl6qiwjpg86dnyx9-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/4r23hvd7zs60nj9f0cpi14qnqrhnc095-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/w87l6yi42pi7snlxdjv9asr9pjllpa5s-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/niwczcwy8ajiq9zgmayynlnkxa0f230m-python3.13-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/ddnxw7h8xh13bzbh00yx0bzi9n4n7i16-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/ygi0d1kxnvch7fwqa78g1bw7f49wfni8-python3.14-msgraph-core-1.5.2 \
  /nix/store/knf1i5afr9y00i2bsaa094blja4jcdn6-scoutsuite-5.14.0-dist \
  /nix/store/rrx4v08l8byzarjs5hwz3n4na2jfbq21-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/lvgvkj2x6his90wl5170dngzv9kj67iy-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/0zkk30adhgylslpz71gfw07qk9wg66lp-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/6gqkv3mlpm0bvq3cbccc1ypz03prkq0s-python3.14-std-uritemplate-2.0.13-dist \
  /nix/store/2glc9dqbsnpr8nwrnva3d050j2zz54gd-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/0fl20n85jqhgkxl8qjn4d200rpmylwsk-python3.13-mailsuite-2.3.2 \
  /nix/store/0pfasjplm98jwacn5sncja32jbpqv5lw-python3.13-msgraph-core-1.5.2 \
  /nix/store/123p390z7b3k40k9ijm0qsj6piy9hm4y-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/2mj7kvsd6fm7rflg86kbmpyfczynmqij-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/idk75wfvkw7s4nagq940qcp7k569d4am-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/5wdxf878d131mcqqf201wav6d4yfd27p-python3.13-microsoft-kiota-abstractions-1.16.0-dist \
  /nix/store/5vkhg4ad8yqqga976si5lkci311xjynp-python3.13-mailsuite-2.3.2-dist \
  /nix/store/63dy29qy3pm2bacng5f3hfcyjrns54ph-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/s8kcnx8vlnlm3220aizv3i82fy3dlan2-python3.14-microsoft-kiota-abstractions-1.16.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/csxvl9qfawj77his39kngd430s75d891-python3.14-parsedmarc-11.0.4 \
  /nix/store/pi876j81mzqwx6ijl8dk4qym172m4lzj-python3.13-msgraph-core-1.5.2 \
  /nix/store/ph5hgfsyi01z6hgvha6y4mlycyr054ax-python3.13-microsoft-kiota-http-1.16.0 \
  /nix/store/2nw8frr1k4k1mdsmh7mw1pwjk6g9adwq-python3.14-microsoft-kiota-http-1.16.0-dist \
  /nix/store/6lri72v4mj4ha326h6advpvrkiw0xvkd-scoutsuite-5.14.0 \
  /nix/store/v1z4lwcpqhbcvw80lywzpljh2d7xnswg-python3.14-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/i0rajjfbiiq4z3prf319dfy3xhy2rfmc-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/4w2748dzk9ajibwlznnw870h9s39k612-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/z7qrx5xfnnx6d5hwjwli04i7bz9qw9y3-python3.14-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/75wdhzbmi4i5gpf0w6sxmci7dgq0s7s4-python3.13-microsoft-kiota-serialization-text-1.16.0-dist \
  /nix/store/82r360lbpfp0n7c1n7j4hy4s12pz19zk-python3.13-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/59j1f8j3drsz73x3vv59bhrj8xnf08w2-python3.14-std-uritemplate-2.0.13-dist \
  /nix/store/5jpifrlcx3md4074y77mr7ln3wbbpb8g-python3.14-parsedmarc-11.0.4 \
  /nix/store/h1dz9s1zjd5mpjysbyf4ipwysv480lja-prowler-5.47.0-dist \
  /nix/store/p4z4pwdfd8jyhiqwqdi421yjxfsvgg93-prowler-5.47.0 \
  /nix/store/6d3mr37ms9s91pf1jpr3fgxf694kyqxl-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/3yvwqbms5bf8lk6r5slngpj1vgc4i9vv-python3.13-std-uritemplate-2.0.13 \
  /nix/store/pjnfwgqvl4gh0lv2dz132a2lrddspcay-python3.14-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/p7i9ws6jmp41mwcfhq79qvp7scb45sgk-python3.13-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/y33savjmfc764jj2qlkplz2j77lxzd1z-python3.13-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/vbb6jnnr1cxykv3xxrvfpd8yjsy3s10l-python3.14-mailsuite-2.3.2-dist \
  /nix/store/ji8p7nr82bh13z6qbv3gcdsixpash9vn-python3.14-msgraph-sdk-1.65.0-dist \
  /nix/store/b8qrrlhw00d3q47pb9146vfzv8fs538b-python3.13-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/ahm2sb662x20lhppgrgxjmqng538y4p4-scoutsuite-5.14.0-dist \
  /nix/store/nw05biin7kv3pdjgfbhggjcs469s1whv-python3.13-std-uritemplate-2.0.13-dist \
  /nix/store/phr05xqfdypqxhffk58ydis2nc3sy5sp-python3.13-msgraph-sdk-1.65.0 \
  /nix/store/78sr6zw1nmlls1vmjsz12x973q1fc9ic-python3.14-microsoft-kiota-abstractions-1.16.0 \
  /nix/store/v0qn5qdgkk7sh7lmd6bak6nppkakx69b-python3.13-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/fzv45hx1mx1k0hhcdv96kd2ymilym9bq-python3.13-mailsuite-2.3.2-dist \
  /nix/store/yis9lbw77db2js9310kyzcx2sywp6xwi-python3.14-microsoft-kiota-serialization-form-1.16.0-dist \
  /nix/store/p76zdqgfssk150bzwhb81pm81djj4aj4-python3.13-msgraph-core-1.5.2-dist \
  /nix/store/s9831wphikxhj9754mhja6zbv9mckyaa-python3.13-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/05fi1kfl02a7qyyri6va0syjzqniiy2l-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/yxz6zdiqc43cnn82l1k1n8046kbdp1v3-python3.14-std-uritemplate-2.0.13 \
  /nix/store/7xs8b7cyd8hrq7gwyqzdj5qydf25i033-python3.13-microsoft-kiota-serialization-form-1.16.0 \
  /nix/store/py03i8w0ywkkmiqj2gf8abv0iivs8g6b-python3.13-parsedmarc-11.0.4 \
  /nix/store/3vids8425cdsj7k4cyy7m8lyfbx4ba1x-python3.13-microsoft-kiota-http-1.16.0-dist \
  /nix/store/11k7rjwyc6zs9hpil6yq29gfakssq599-python3.14-microsoft-kiota-serialization-multipart-1.16.0 \
  /nix/store/rk8y195kn7r5nj1ch5ydv659al56f4dp-python3.13-mailsuite-2.3.2 \
  /nix/store/cxw22qwfllk2apiifn8a2djlbkjyifjk-python3.14-microsoft-kiota-authentication-azure-1.16.0-dist \
  /nix/store/f0lnkrk2pkb038cbj6c872id8l1m93xw-python3.14-microsoft-kiota-authentication-azure-1.16.0 \
  /nix/store/3lygm39f3llndhvl7ky96sadyw2i078p-python3.14-mailsuite-2.3.2 \
  /nix/store/az2lhis7y8qpx84z688vciad000v1hkl-python3.14-microsoft-kiota-abstractions-1.16.0-dist \
  /nix/store/y853r1sxx7zgw5852k3s547gs7v4gjyn-python3.14-msgraph-core-1.5.2 \
  /nix/store/43x7yhc21pnhc2bghg50psyns3g6yrld-python3.14-microsoft-kiota-http-1.16.0 \
  /nix/store/fnz6zb50rm0qw76x3q1dvx8knqxzjx6y-python3.14-microsoft-kiota-serialization-json-1.16.0-dist \
  /nix/store/6rg155qn91hwc4rl1n1n6indfwr8fnbq-python3.13-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/d34k3rrvyc50s0h3cpacyhp48lcjci6w-python3.14-microsoft-kiota-serialization-multipart-1.16.0-dist \
  /nix/store/fhmcc8w0x5zcj4f5s9bvjzh89yc5vbyf-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/c08zy76b1x82dpkpv42v97092rs9qm7p-python3.13-msgraph-sdk-1.65.0-dist \
  /nix/store/fqkbmkbrpf68bakcsdnza870f13wikc6-python3.14-msgraph-core-1.5.2-dist \
  /nix/store/j0l94pafmbl93nc2m0b6isbrr54kk1d0-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/sj54gzmykb5xw008g85p5i8cf4jrkaz7-python3.13-microsoft-kiota-abstractions-1.16.0-dist \
  /nix/store/48s6l9pnlv0y4x046gsxv2qqzxs4nnmz-python3.14-microsoft-kiota-serialization-text-1.16.0 \
  /nix/store/nrz48szad0avqc6svq011qc20msk150j-python3.14-msgraph-sdk-1.65.0 \
  /nix/store/6arla7y6nn577rng39hmvbywwlcn59fk-python3.13-microsoft-kiota-serialization-json-1.16.0 \
  /nix/store/7w301axymislp1bqhabjjb54kw564p33-python3.13-microsoft-kiota-serialization-json-1.16.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- parsedmarc
- authentik
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.mailsuite
- python313Packages.std-uritemplate
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- python314Packages.std-uritemplate
- python313Packages.parsedmarc
- scoutsuite
- prowler

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- parsedmarc
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python313Packages.std-uritemplate
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- python314Packages.std-uritemplate
- scoutsuite
- authentik
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 27 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-abstractions
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.microsoft-kiota-http
- python313Packages.microsoft-kiota-serialization-form
- python313Packages.microsoft-kiota-serialization-json
- python313Packages.microsoft-kiota-serialization-multipart
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python313Packages.std-uritemplate
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-abstractions
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.microsoft-kiota-http
- python314Packages.microsoft-kiota-serialization-form
- python314Packages.microsoft-kiota-serialization-json
- python314Packages.microsoft-kiota-serialization-multipart
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- python314Packages.std-uritemplate
- scoutsuite
