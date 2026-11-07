From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Sat, 07 Nov 2026 11:34:57 +0000
Message-ID: <565941.c6706338613@nixpkgs.nixlore.dev>
In-Reply-To: <565941@nixpkgs.nixlore.dev>
References: <565941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565941#issuecomment-6706338613
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 565941`
Commit: [`f0caf0f10eef2a4800bd5349cd2fa0bff275a12e`](https://github.com/NixOS/nixpkgs/commit/f0caf0f10eef2a4800bd5349cd2fa0bff275a12e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0caf0f10eef2a4800bd5349cd2fa0bff275a12e..pull/565941/head))
Merge: [`63c69144522f0a65c7397bf5d0c74ad89e59b404`](https://github.com/NixOS/nixpkgs/commit/63c69144522f0a65c7397bf5d0c74ad89e59b404)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42367540370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jb8imyqb73g8b0k9sk42qawc0swj23iv-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/2lf1g0lc28369cb1ynn2zld0f6p7pz1j-vwsfriend-0.24.10-dist \
  /nix/store/vcbv10hdys1mq90l3vmkhdm3vzazcx2q-python3.14-wtf-peewee-3.2.1 \
  /nix/store/q8naa8ljc3gfh8vz9hw4v9chymz5bpan-python3.13-starlette-wtf-0.4.5 \
  /nix/store/0icq8cwnzwv5hr86cs1936pvrjq9kyi9-python3.14-wtforms-3.3.2 \
  /nix/store/lfi6hnylq7pvzxc3fw3r9fvzd2bvphcz-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/h4n987z85mhpc2jrwp3wxxvw8chkrhmv-changedetection-io-0.53.6-dist \
  /nix/store/zayz99pqn5dpdlrb4n87nl65ylzpjyca-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/iaklddxrj9w0yjcx87afi65g3k0vq883-vwsfriend-0.24.10 \
  /nix/store/gmsx8vw8nagx4b4k2p0rid77hparz3al-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/nnkyjm6m738zb73k3ckkzzxypm0d9rd7-python3.14-icontract-2.7.3-dist \
  /nix/store/msh2l11vr56b8sf06d9pimwfrlfn4j8s-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/8f5ld0srv2ywrqbxlidmzdm4ca1fc8jn-python3.13-icontract-2.7.3-dist \
  /nix/store/hmgahw6idkngmvcapnrdh9hnvriqhajp-python3.14-vaa-0.2.1 \
  /nix/store/r7mba4jc2py1rlvxn6wr4p72ha16i734-python3.13-wtf-peewee-3.2.1 \
  /nix/store/wprcn1w8ly7mpba0xgi11lmzxmwd1rgb-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/059f75xzgk08nqhppq38rz81vrz1vxna-python3.13-wtforms-3.3.2-dist \
  /nix/store/8cikazl9lqss8p6c214yyflwaw109nmv-python3.14-beanhub-forms-0.1.3 \
  /nix/store/ddhsas470lg9wlzrdjia39spxi992bpf-python3.13-vaa-0.2.1-dist \
  /nix/store/iqpjy7wwgdlzz1np8vsckpd6ksm8b2bp-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/96806jifmgdbrgd130knjiyf6ps0n1i2-python3.13-beanhub-forms-0.1.3 \
  /nix/store/q3rwmzx3zmq8x8pb5ivqdk03nqxfjry5-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/4fan2db7pfckv0b0ck2gramwjnjf6iba-python3.14-vaa-0.2.1-dist \
  /nix/store/93m38g581s3k366i40sb2rcx4f7wi56c-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/7fxkkf5cdh6vppipz16arrmwx1vaw7sl-python3.13-icontract-2.7.3 \
  /nix/store/6drz170ybgcshgi223azh0sn4mi3rx48-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/nhzy56ynarz5kv4ikxx2ngmair283sh9-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/2ljpb5lnscwah6qd3bxj13v9izqg7g41-python3.13-deal-4.24.6 \
  /nix/store/8zcsfdrnlaivzcj5xh0xf53zr0l52r0b-python3.13-vaa-0.2.1 \
  /nix/store/9a8sy7iqwiv3ybn8zyghg9f1vh6rzcy4-python3.13-flask-wtf-1.3.0 \
  /nix/store/0vp7fq9m972rscv38c24xnh0gh8lwdlz-python3.14-icontract-2.7.3 \
  /nix/store/p2gdjma14dh8vqwlwdf8s5vhp47s6nr4-python3.13-deal-4.24.6-dist \
  /nix/store/56drpw31kq2a8qbh9mxncnccwaqlh4kg-python3.14-starlette-wtf-0.4.5 \
  /nix/store/bvczx50x4dxblx5mpg7cnx8421w8117q-calibre-web-0.6.27-dist \
  /nix/store/kl5db15sa2cm572ajqmlcy6zaynnqxp5-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/dnn5mffj7igr03xg5sqmxcvsnbjbc3s1-python3.14-deal-4.24.6 \
  /nix/store/hx4h6pkqkxymljriz8bh6v07k8bp9kyy-changedetection-io-0.53.6 \
  /nix/store/d0n8xc6cbz7zmfc2x6b70lj18d9n456z-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/f5fdn6mpn4iiwi6z6rrf9pwkv8p6im3z-python3.14-flask-wtf-1.3.0 \
  /nix/store/vwymcf6fssn2rp5rkmrir8b3bqgz6l57-calibre-web-0.6.27 \
  /nix/store/93h3whnrba5xrdwg9vj57giiwb60ck2q-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/8mi7dpqaxbgx8vajv516n42hvcj5qs0b-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/7wbwm62f0lcgizrifppvqi6yyv006s31-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/h5x95ksj2w9f40iq3qvdyqkpy3g8f0qg-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/cb5fbgib3zy02bz1npvprg7g4awn2s4w-python3.14-deal-4.24.6-dist \
  /nix/store/5gn0lka1w02dic7cprn4539aahakh1ha-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/4z3yb77drnpgs1vp87kffm8mjf15xf21-python3.13-wtforms-3.3.2 \
  /nix/store/9a49651kfwgwpdf19ccwnczglx9pkw30-python3.14-pylddwrap-1.2.2 \
  /nix/store/x6nkhdpyh0j51w04k83h7j453hzxgp24-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/lklb5yf0g3wpn58v53gc12bpr76ddvbc-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/49bc5vzv8jhbxmn107mjay52b59sxrig-python3.13-pylddwrap-1.2.2 \
  /nix/store/44pjc9wc4zj5khnh5k2cwywxvy1gqiyy-python3.14-wtforms-3.3.2-dist \
  /nix/store/1sj9znzaxfy5771yaxqrgndpgq857p9a-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/q7hr180xmzbwwdi33jz0zr15ax2709a6-python3.14-flask-ldap3-login-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sg7rjb8ng2i894zvln6sbrqp8gl80m8b-python3.13-beanhub-forms-0.1.3 \
  /nix/store/cd3bw3q3s88rnyl90l27cg74mkdbiv3r-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/7w3xn9f9j0ghzg04k8bmpfq7arfp0xir-python3.14-wtforms-3.3.2-dist \
  /nix/store/sqzwb50yla0nn410nn5n122h1vrxxfd7-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/1y53njgcpk201dsj4jw3a9nxifyanpxx-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/xv9hbmb0mxd59j5n9nwpp3jr28365gmd-python3.13-flask-wtf-1.3.0 \
  /nix/store/5rw23vna0dkzijp5l0jlhfgwl4wigms9-python3.13-deal-4.24.6-dist \
  /nix/store/vgbvwzqz08rgw33kxrv5mcwbdl2vpvba-python3.14-icontract-2.7.3 \
  /nix/store/a4706hhw41aw2ljs8qwqs9ds4k2wp49d-python3.14-vaa-0.2.1-dist \
  /nix/store/vkvl37nmbnaazkb8jisc93gqskdwnd5x-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/cslw7v7mk3pm04s6qj0cjc80gaias0bj-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/cb6pchf2rvmgizih5cg2n0wmhml82nbb-python3.13-icontract-2.7.3 \
  /nix/store/kyqkvi2k3n2qm831a4hwnbk1xwm7cl40-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/nqsv70vwqgif6krlsr8rlzhczsk7andi-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/6nr18drngyq1aryczg9c6jx27z0sppbh-python3.13-starlette-wtf-0.4.5 \
  /nix/store/wdmk5mkhhvzwxfxz0r47p5ibcmrm79nj-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/073zjmc7v4x8xild89798kz463h446d2-calibre-web-0.6.27-dist \
  /nix/store/iysv6gcyaapz993xj2swah04zrfd3v1d-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/sils9q0slawyr9jv1x8sbhv0aw7x3i4d-calibre-web-0.6.27 \
  /nix/store/kankwhiinrldm0whiz9a1h57fg1f31sx-python3.14-flask-ldap3-login-1.1.0 \
  /nix/store/4q5xl7277230nh7asw7yqmv9wabcwnmy-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/fw8p80yzym67hxrznm09nybm0irjbdyb-python3.14-deal-4.24.6 \
  /nix/store/fk4xsfx9dh0pf2m890p3ryi42k0y3bv3-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/4ml8wp48lb36avmk4sr3zf9w9gqi4f55-python3.13-vaa-0.2.1 \
  /nix/store/dip51fiq0k7n6r9rvhjw1rkzbbbmavwi-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/f59slvqaw2g0ji1jyn1msnwca8dlvvfw-python3.14-pylddwrap-1.2.2-dist \
  /nix/store/xd8p2fbfhh7vif4n0qsiri5g162fzhsd-python3.13-icontract-2.7.3-dist \
  /nix/store/r3hm9w4y2vs6znvfwyh16caqdzn6nmny-changedetection-io-0.53.6-dist \
  /nix/store/9hfdkmq2nixgfbldbp6ycg3mn6mi8w8n-python3.14-starlette-wtf-0.4.5 \
  /nix/store/vsbx47nzbpj50rbjyy6jhybm0kiswhq3-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/hxqwqp5d6zc7vq9ysv1fciqx9v2l0y58-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/0w0hc1jf11rxwamgzgf1l7wr41362wa3-changedetection-io-0.53.6 \
  /nix/store/678qxjl1lv20g79ajspvh7721bnbf6k7-python3.13-pylddwrap-1.2.2-dist \
  /nix/store/marzvc8pkhql8slr5wl2g3rlg6xflmqz-python3.14-wtf-peewee-3.2.1 \
  /nix/store/lwi70y31j38cxqacig96axdfjdps3mj8-python3.13-pylddwrap-1.2.2 \
  /nix/store/rrx4hx47qnqimzysaf9nm2skd6a5657j-python3.13-vaa-0.2.1-dist \
  /nix/store/dc042g7bafy4jnls2mpy9aiym5fxmaj9-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/dwllr43h3ikp28a30h26n83s5m8rm0b7-vwsfriend-0.24.10-dist \
  /nix/store/aglnb9v4zwbwm67ay2rvf6npidrk1mhb-python3.14-icontract-2.7.3-dist \
  /nix/store/qsjnpf2x3hndn82jr9xx9gfa9nk6f2pq-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/vs2ccmj3n4qlsbqa7z4jg1wkllbmr94r-vwsfriend-0.24.10 \
  /nix/store/s0ms12knzwg6d6938rppg4jg9y12x5dp-python3.14-pylddwrap-1.2.2 \
  /nix/store/mdsfxqxd17nrang8z4bqh9f9xmxr4rzy-python3.14-flask-wtf-1.3.0 \
  /nix/store/iw6c1h3fv9vw9fnch4nyfccwg3rgcakc-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/s1qgn2afycwp06vccilahd0406rp1jv7-python3.13-wtforms-3.3.2-dist \
  /nix/store/58jna3ia7w85sasjz9p5mlbjr5skyiix-python3.14-wtforms-3.3.2 \
  /nix/store/imnfg1irmjlsk8w1caz4h5j614l6inp8-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/9g4zr2czqlpykv3f47jli5f8yd7bxhww-python3.14-beanhub-forms-0.1.3 \
  /nix/store/b8wp475df68l5wk96zk3pirlkb6m2bqw-python3.14-deal-4.24.6-dist \
  /nix/store/p31jr2i2rsy6m3bxq85v6xbiksrf3la9-python3.13-deal-4.24.6 \
  /nix/store/lhmlihzp6kxg0cxm5j2959y03ahmdc44-python3.13-wtforms-3.3.2 \
  /nix/store/xnn04g59nb5nzysghdjdy5yspcrvi9v7-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/5nd246rahg9halwmfrwnhrx71ffkgqs5-python3.13-wtf-peewee-3.2.1 \
  /nix/store/7g8z0ziryhd0ssc0aqpyv7ycv6wjjl7r-python3.14-vaa-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mrdajwwms0l72fpr4ky6csg45xs51acc-python3.14-wtforms-bootstrap5-0.3.0 \
  /nix/store/470cngajg2fgqxz0zkqbnfs5y6d1w9ay-python3.14-beanhub-forms-0.1.3 \
  /nix/store/3ghfainfj14g4yar4nx83p8im18zp1wx-python3.14-flask-wtf-1.3.0-dist \
  /nix/store/ss7g9phb2acmbp52jnbrnhz8nhh3c97j-python3.13-flask-wtf-1.3.0 \
  /nix/store/s96rvahbspbgrxj4n90dn86hw6akq2nq-python3.13-beanhub-forms-0.1.3 \
  /nix/store/pnb5vfad2w855n0gb02jzc0b1dpifff6-python3.13-flask-ldap3-login-1.1.0-dist \
  /nix/store/8610bni1zasyliqqmmrkyqdlxhaxdp4w-python3.13-wtforms-3.3.2 \
  /nix/store/7di9h9kjjlw32l9l06mbypcla5h5yjaj-python3.13-icontract-2.7.3 \
  /nix/store/jkc3wd6g5bq0hgj04pbq0y983lh21npj-python3.13-wtf-peewee-3.2.1-dist \
  /nix/store/winjakx7a2n3yqncm85ajn94yl69ywj7-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/vg36cbl00bwz3wsbhvf8l11qis8wrdgs-python3.13-flask-wtf-1.3.0-dist \
  /nix/store/f4w5za08hiy0ybmlxyig9yaijmc36ggv-python3.13-wtforms-bootstrap5-0.3.0 \
  /nix/store/fnw420bd7nj9nj1s3m635qvzi4sc8515-python3.13-vaa-0.2.1-dist \
  /nix/store/2431mcj2gr1hmpmrfzvcn65gxf9dyk2b-python3.14-wtforms-3.3.2-dist \
  /nix/store/pdkva9ma2fxndf7dkz9rygkzd9q62cqv-python3.14-wtforms-3.3.2 \
  /nix/store/y6m6iahwz79ii9xhhdkr9wkyjhv7a0jb-python3.13-starlette-wtf-0.4.5 \
  /nix/store/va7yd3svlp3nq053pw2n2dmxy2mb2k98-changedetection-io-0.53.6 \
  /nix/store/mgzfr22gq7gvbz8648j5f4xl17jvla7q-python3.14-starlette-wtf-0.4.5 \
  /nix/store/10sx2g4af3nvkfqvp0p03826wv595m5w-python3.13-deal-4.24.6 \
  /nix/store/k3s97803xg2kl49zrmlxggik3iznwlha-python3.14-icontract-2.7.3 \
  /nix/store/k7a7zl4cgd2abv8sxs0r292a0zpg5wah-python3.14-flask-wtf-1.3.0 \
  /nix/store/0mgffl3cvq5vljskxl40vlj2dlli9kj7-python3.14-wtf-peewee-3.2.1 \
  /nix/store/h4p0lshayh1sjf226r78jjbj29mld5wd-python3.13-vaa-0.2.1 \
  /nix/store/z70i6839flnj0nysabwxk1gfm2hmp44a-python3.13-icontract-2.7.3-dist \
  /nix/store/90n3sr4im2ylgc3ybig9ccs8ywv4yadx-python3.14-icontract-2.7.3-dist \
  /nix/store/imgl2k1mkhvbfj6z3q4nqrsi7p465xj4-python3.14-vaa-0.2.1-dist \
  /nix/store/fynbikllp6wa307fnam4yzkp7lz1sx0v-python3.14-deal-4.24.6-dist \
  /nix/store/q8qx8hkgb7hcvyj7wv9fw22iaycvqvq3-python3.14-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/ss1ssidscif622nw7z54xhgz2di1n0yg-python3.14-flask-ldap3-login-1.1.0 \
  /nix/store/fbzlbzhffq2yfbq8xknskippvjil015l-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/z71ki3cd94vybgbdf1ljjkrimfdh7znv-calibre-web-0.6.27-dist \
  /nix/store/rcsk24di2d2cwiy84gsbg8b9qff2qdxp-changedetection-io-0.53.6-dist \
  /nix/store/8fg0727av3x72phc0s8d4blm56gjdc3b-python3.14-vaa-0.2.1 \
  /nix/store/8xmg2v5bn8b37fafkpla7rhyjjw6yvqs-python3.14-deal-4.24.6 \
  /nix/store/nbfz0gygg0rh75qv4yw944vvkd86afkb-python3.13-flask-ldap3-login-1.1.0 \
  /nix/store/ibcbijvif4akw2d6nsd57lg80l5b2pn0-python3.13-flask-mongoengine-1.0.0-unstable-2022-08-16 \
  /nix/store/a3b0b8rgby7hhmski23lwwcmix6n6l80-python3.13-wtf-peewee-3.2.1 \
  /nix/store/0cmznz7ib6ch1h41svqz85qf9bbrc2g9-python3.13-deal-4.24.6-dist \
  /nix/store/0apr0aqab1nrny7pf642591xx5scfihn-python3.14-beanhub-forms-0.1.3-dist \
  /nix/store/zxyjac56fli8liz0m8hww08y3mkjsqza-calibre-web-0.6.27 \
  /nix/store/ikqdpkjhsn590552il426wnx3bxjq7wd-vwsfriend-0.24.10 \
  /nix/store/wflr84xhyz70lbjd1hy4pqrrj1vkqpm0-python3.14-wtf-peewee-3.2.1-dist \
  /nix/store/0cnxkjb12cpjimlr5srcqn3nakj6j0xr-python3.13-starlette-wtf-0.4.5-dist \
  /nix/store/7lcn9dzsy2lawcaq92jikm729s24axfh-python3.14-flask-mongoengine-1.0.0-unstable-2022-08-16-dist \
  /nix/store/mgg5j16kj3361nwilbbxkrlby6pcv579-python3.13-wtforms-bootstrap5-0.3.0-dist \
  /nix/store/ilqqgphg90rgzmw6xv6ba56s7wv605d3-python3.14-flask-ldap3-login-1.1.0-dist \
  /nix/store/pa17wrp7syka3y969x02hzflji5f11xx-python3.14-starlette-wtf-0.4.5-dist \
  /nix/store/z2nc3zk83vgv98bybn8br189casmg03s-python3.13-beanhub-forms-0.1.3-dist \
  /nix/store/cnpmq1va1rjjgn0bwchqsq4x8mqf60hp-vwsfriend-0.24.10-dist \
  /nix/store/q1cj2h1xrqgfspa4cki88jgmdqpz4jd5-python3.13-wtforms-3.3.2-dist
```
---
### `x86_64-linux`

  :x: 16 packages failed to build:

- beanhub-cli
- etesync-dav
- irrd
- mediagoblin
- pgadmin4-desktopmode
- pgadmin4
- python313Packages.beanhub-cli
- python313Packages.flask-security
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python313Packages.pysfcgal
- python314Packages.flask-security
- python314Packages.flask-admin
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy
- python313Packages.flask-admin

  :white_check_mark: 27 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.starlette-wtf
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- python314Packages.vaa
- vwsfriend

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- beanhub-cli
- etesync-dav
- irrd
- pgadmin4
- pgadmin4-desktopmode
- mediagoblin
- python313Packages.flask-admin
- python313Packages.beanhub-cli
- python313Packages.pysfcgal
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python313Packages.flask-security
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.wtforms-sqlalchemy
- python314Packages.pysfcgal

  :white_check_mark: 27 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.flask-mongoengine
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python313Packages.starlette-wtf
- python314Packages.beanhub-forms
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.deal
- python314Packages.icontract
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- python314Packages.pylddwrap
- vwsfriend

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- beanhub-cli
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python313Packages.flask-security
- python313Packages.pysfcgal
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy

  :white_check_mark: 25 packages built:

- calibre-web
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.icontract
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- vwsfriend
