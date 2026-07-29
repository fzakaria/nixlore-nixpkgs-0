From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mapclassify: 2.10.0 -> 2.10.0-unstable-2026-07-20
Date: Wed, 29 Jul 2026 16:03:21 +0000
Message-ID: <546640.c5120360289@nixpkgs.nixlore.dev>
In-Reply-To: <546640@nixpkgs.nixlore.dev>
References: <546640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546640#issuecomment-5120360289
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546640`
Commit: [`3c248348cfa74195d534db7dec42418cefaf0d38`](https://github.com/NixOS/nixpkgs/commit/3c248348cfa74195d534db7dec42418cefaf0d38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c248348cfa74195d534db7dec42418cefaf0d38..pull/546640/head))
Merge: [`2c118687f0d79529e9c21650607942a26989f992`](https://github.com/NixOS/nixpkgs/commit/2c118687f0d79529e9c21650607942a26989f992)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30465670496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/ia3c1wzn9q5a0sw3a8a8ykazzgwgrlpn-python3.14-osmnx-2.1.1-dist \
  /nix/store/kaqvrd62ckfgizik3aky8pvs3nfmyb8l-python3.14-msticpy-3.0.2 \
  /nix/store/q0wm8bz5grgqrkagwk3ka71dg8hln54a-python3.14-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/rn9503wihybck3yds8hvby5sq7kabf0i-python3.13-folium-0.20.0-dist \
  /nix/store/mzzrr1qp9g09h8xaayq76jgg8rygvi55-python3.13-streamlit-folium-0.27.3 \
  /nix/store/mqh00pdai0g4kspym1d8r4fgcyzi729i-python3.13-osmnx-2.1.1 \
  /nix/store/vfrpvy3raqy49500q51jdwh746ggvjcp-python3.14-wktutils-2.0.0 \
  /nix/store/ip380zx4drbfs0hw1qnjlx7i322b9phk-python3.13-bsuite-0.3.5 \
  /nix/store/qkdm33wmazk3kfbyzws8mw1khh2ri9p2-python3.14-inequality-1.1.2 \
  /nix/store/vi8xhi0sxm6wl26njg2xxaq05h34z6ip-python3.14-momepy-0.11.0-dist \
  /nix/store/yb0bawr2dsb74n9j56c1fv4jbvr3sfs8-python3.13-inequality-1.1.2 \
  /nix/store/1fa5gx8i65g1pyhb9iwr3m1a03fmp67g-python3.14-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/fmmysfqm3f1lby0k13dyg66825j8h3x4-python3.14-overturemaps-1.0.1-dist \
  /nix/store/m7i8jiihn5mv1swwfzqqiwz7bs03503w-python3.13-alphashape-1.3.1 \
  /nix/store/741vq1r2k4lrx6l75jnl6wnpm17rmiw2-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/y18dbywk3n5jq8xl4mfbilb0yijrp1sh-python3.13-plotnine-0.15.7 \
  /nix/store/m740wd0ric849bkyvy1wwzm42rcfyns9-python3.14-odc-geo-0.5.2 \
  /nix/store/ix651jw4xxfzw932fshph69wsvs2xyjg-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/d9khrp29h6902dhxx84y5j58h9sv63vs-python3.14-wktutils-2.0.0-dist \
  /nix/store/f8qd4fkxbm9dpx6yaklcp0ay0bn1xbl7-python3.14-streamlit-folium-0.27.3-dist \
  /nix/store/nz9l9myv3qqwxz6bbm1syxgzramxb9wc-python3.14-geopandas-1.1.4 \
  /nix/store/zv2wvjapvxmhas8fgb8czlqvc4fnyd9n-python3.13-libpysal-4.15.0-dist \
  /nix/store/sa88yyyg2almvzd28k388d2ai8frfi5s-python3.14-alphashape-1.3.1-dist \
  /nix/store/4rsnsqmyinz1f7nib6974d2spvd92zwk-python3.14-libpysal-4.15.0-dist \
  /nix/store/ajz8s510vw46wg48gxbcpsc8d1ph3bw9-python3.13-odc-loader-0.6.4 \
  /nix/store/88h423kvkl5xkzcfrnrphv7kj7n4kads-python3.14-geoarrow-pyarrow-0.3.0 \
  /nix/store/6qdki08ryr5f0hhhp8mzykpnzfx9yyif-python3.13-geopandas-1.1.4-dist \
  /nix/store/pv8jwxk0ycx9s47lkqvl6s0rvnywmm9d-python3.13-odc-geo-0.5.2 \
  /nix/store/svmf968s46fii68vzbbqz6kzqaf80a9d-python3.13-lida-0.0.14-dist \
  /nix/store/bsm52bvmba8jihlgys96ixyxikrhq6m4-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/7kw3w5rf8vxi26ab32gg60daf8282zkb-python3.14-geodatasets-2026.5.1 \
  /nix/store/iabs621dxhispxl55z1g1fi1fyrhyyky-python3.14-folium-0.20.0 \
  /nix/store/ypv0cq3z9l4d1i64wsmrza3jjkc0j3qb-python3.14-momepy-0.11.0 \
  /nix/store/h4j063vrkhqa2x7ha0y10wdsn9mljh8r-python3.14-osmnx-2.1.1 \
  /nix/store/p5bp4q48sq8a0fqgiklhirx41gw8xpw8-python3.14-geopandas-1.1.4-dist \
  /nix/store/wzki6q9f7v7kqc4w1sgqv0xh2cc704kl-pyspread-2.4.5 \
  /nix/store/zmjpf2ywrr4r787h6m16l5dl2p7ksir2-python3.14-lida-0.0.14-dist \
  /nix/store/n4825g396nb0r1frq14sra82hnhf0bi1-python3.14-plotnine-0.15.7-dist \
  /nix/store/b8r7xvsw8v8d8z55b5fzcg9j9ihpp4xr-pyspread-2.4.5-dist \
  /nix/store/72s4wnn38hndmaviz4my3w7x1sh9avzm-python3.14-alphashape-1.3.1 \
  /nix/store/8wf1wksvd522ymwr2d4ns8r0h8j2wa5c-python3.13-wktutils-2.0.0-dist \
  /nix/store/mpskj1s93bv98fvygpzn2m1x68yfwvyj-python3.14-bsuite-0.3.5-dist \
  /nix/store/xn3mb68r4vgcc5bbr1agl6cmxhnpil3w-python3.13-plotnine-0.15.7-dist \
  /nix/store/yfpqmacndi4vpm2wdk38qlnfr02r7fjc-python3.14-msticpy-3.0.2-dist \
  /nix/store/za9aybxiz6fj9a70id625al0fsxrs2j2-python3.13-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/n6cgm5q4wziv1x89i39f3lf9lad9kas0-python3.13-msticpy-3.0.2-dist \
  /nix/store/gmfwzbi0bh4jwm390jdin3ws5r0ihw01-python3.14-lida-0.0.14 \
  /nix/store/miwd2pa5b4dis65y6q3f5x0bv2mbd221-python3.14-overturemaps-1.0.1 \
  /nix/store/hbzqdsx1vqw73r3aiszh89pgik9p8px2-python3.13-libpysal-4.15.0 \
  /nix/store/f4q31c7ahaamc1jq26k5lcikbdic46zh-python3.13-geodatasets-2026.5.1 \
  /nix/store/bwrhmkzg6gxrk8p034qch617a87l79ym-python3.14-odc-loader-0.6.4-dist \
  /nix/store/4kcgg06xfjp2sqa6f44591gfgwh08x1b-python3.13-odc-geo-0.5.2-dist \
  /nix/store/36nc3ps50609r2vzjyz9pb4d4kl99va3-python3.14-odc-loader-0.6.4 \
  /nix/store/imsbw3aw2ig4saschj80m1hgpvrlsa63-python3.13-momepy-0.11.0 \
  /nix/store/3ganc8zny36rqv0s176qfnk8b6c1kjw0-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/mlvn7ssrqn64q8mi1blfn2djw3219qkc-python3.13-odc-loader-0.6.4-dist \
  /nix/store/wyr076ly033gyb836c1dnv1ydfj1dml9-python3.14-libpysal-4.15.0 \
  /nix/store/l20yk2d7axxnh6ra78hsx68kn9zq3lp4-python3.13-inequality-1.1.2-dist \
  /nix/store/0vmy77llb9lv2r3plkv9aw932frj728q-supercell-wx-0.5.3 \
  /nix/store/rhai37xhcm8d74yx3m7wcyyxdxwvhcbs-python3.14-streamlit-folium-0.27.3 \
  /nix/store/611vlnvbhivcznq3k6jclrszn7mwd0gq-python3.14-inequality-1.1.2-dist \
  /nix/store/cjazl4hbyxcykgczkq6iblxsbpi8y3q1-python3.13-bsuite-0.3.5-dist \
  /nix/store/fhap3qgrsmi37w21ccv653rn0hq5jag0-python3.13-wktutils-2.0.0 \
  /nix/store/rmwwf6hdzn3pa3ln0m65m99sd3n527k2-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/cdvwn54cbiblwywzm4sj3n026aaq23s4-python3.14-bsuite-0.3.5 \
  /nix/store/nkba5llnhn303hiihacd4mpgnyhgxzdb-python3.13-geopandas-1.1.4 \
  /nix/store/pprx7ishkclwd7wgf4rn71g1zqj557g2-python3.13-lida-0.0.14 \
  /nix/store/qrxls5mhzqq08l2napd8rgpp5xv4jx4l-python3.13-momepy-0.11.0-dist \
  /nix/store/41d90cwkvmidjz0dq8kc88yfzp70i2js-python3.13-msticpy-3.0.2 \
  /nix/store/93b0dksgwqxcasqai430sj3vkn2i22l6-python3.13-osmnx-2.1.1-dist \
  /nix/store/yq5d33497531j5fhqjr3g7sv81kz97yx-python3.13-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/xzypjhpmg2mi8sqn6jbmzqpja9ap34i8-python3.13-alphashape-1.3.1-dist \
  /nix/store/n6j0w09dz6zx1bw4gda5crlmi84cqvgv-python3.13-streamlit-folium-0.27.3-dist \
  /nix/store/k5vx8anpc71clpm87ld2xpm0zjfr4sz8-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/czli81p49g43jx70fkvcvpkqi8vfmp11-python3.13-folium-0.20.0 \
  /nix/store/d480k259sifa2i2rgyria1kjx0b9f28r-python3.14-odc-geo-0.5.2-dist \
  /nix/store/vrpzifx025vaqw0513r99yh52pr7p8lq-python3.14-plotnine-0.15.7 \
  /nix/store/kw19si082n0s3nbg7vvj31ryli686gg7-python3.14-folium-0.20.0-dist \
  /nix/store/w3m912r8i8ipylhnjd2lklji44zz68rn-python3.13-geoarrow-pyarrow-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lh1v855k99qpp9v10d8j0kg1v94x8hr9-python3.14-folium-0.20.0 \
  /nix/store/9l0ri1vx1d610l3l5p7ga301yqs63nvn-python3.14-wktutils-2.0.0 \
  /nix/store/8vki9a0rnhpy8n3kaw0mkq2yh2qq12v6-python3.13-bsuite-0.3.5-dist \
  /nix/store/5q22pbfdfj25dzzqc3pvb6185zrmc1da-python3.14-msticpy-3.0.2 \
  /nix/store/yqvlnmpmdpbzggwjxiyri4gqki1qs4zl-python3.13-folium-0.20.0 \
  /nix/store/20hxgspisd337ckaky19l1kpfixsylvs-python3.13-momepy-0.11.0-dist \
  /nix/store/7zk5grx7ji5rcn7y0lvkxd2dp81j1x1m-python3.14-lida-0.0.14 \
  /nix/store/5zk77ci7l4nv2d36l0n6i4am8zwm42kn-python3.13-msticpy-3.0.2-dist \
  /nix/store/cfhk6b9fr8cacyh2y51ipac01byz6inz-python3.14-geopandas-1.1.4 \
  /nix/store/d3h5ym5pxnc3jf83xff25014chrqq4nj-python3.14-inequality-1.1.2 \
  /nix/store/idnviv4j3gzla09kv5gf9jnbxwkfvbz3-python3.13-bsuite-0.3.5 \
  /nix/store/kn4mw1kyjxk4h88hhc1aizra67y3d4br-python3.13-lida-0.0.14 \
  /nix/store/kxlrcg5mzsk25p3vfzx0mr8jd28k8amy-python3.14-odc-geo-0.5.2 \
  /nix/store/k2x0lv23mfqba1jixv4sfavjdryyq2a2-python3.14-momepy-0.11.0 \
  /nix/store/5dr7n8fqyq7c1ymwy56whqc0lgxdzk0j-pyspread-2.4.5 \
  /nix/store/x5hhd1m3q2zwc6v796y4habc17y0sx70-python3.13-libpysal-4.15.0-dist \
  /nix/store/59y4ig61y7gvydmlyw6xzg29mk6sb323-python3.13-plotnine-0.15.7 \
  /nix/store/7dp2hq7kr3vrn3ar7kkyzpj2r3mvqa4z-python3.14-streamlit-folium-0.27.3-dist \
  /nix/store/5j2dvyg1ydb6qca3jfxv5w0n77ml2g6m-python3.14-odc-geo-0.5.2-dist \
  /nix/store/32xk0rp2l33fbcngpkjmvs69h7nmijif-python3.13-inequality-1.1.2-dist \
  /nix/store/wncmwgg58bv8skcnxndvp5hncvryv41y-python3.14-plotnine-0.15.7 \
  /nix/store/zd7q8hclqrkm1hgrmivabg9vxidznjij-python3.14-geoarrow-pyarrow-0.3.0 \
  /nix/store/mgaj98sx6w5hmzqcplpx5hbzsq7111gh-python3.13-geodatasets-2026.5.1 \
  /nix/store/wkmjj8b6p8qh3qh16qqgapdfyqjlxysy-python3.14-wktutils-2.0.0-dist \
  /nix/store/jgy66w86063sdcsh6xhk423b7z24b2dn-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/nd22bj6m0b636galp5dd3ki7shnydvdc-python3.14-momepy-0.11.0-dist \
  /nix/store/nnma4pbyzxqc9p3c12ryri4qcpls793q-python3.13-wktutils-2.0.0-dist \
  /nix/store/n6vxr0qr8aiiyqb7avibzpm288dz3q2d-python3.13-plotnine-0.15.7-dist \
  /nix/store/w37ydbkf28cbcszvd42ixjbm14v1g8xs-python3.14-osmnx-2.1.1 \
  /nix/store/km9vm157sidy4fzx1kjqm56w4h2nq4vs-python3.13-geopandas-1.1.4 \
  /nix/store/gqz0j33wfyxy04j3r1zm4pahzl1250fc-python3.13-osmnx-2.1.1 \
  /nix/store/zfhy3psbwcwhwnrlvfmnw9s48a3pk0xv-python3.14-msticpy-3.0.2-dist \
  /nix/store/bbpinmvrjnr64mdfp733qihih1rm2038-python3.13-msticpy-3.0.2 \
  /nix/store/z7p969ya1k169bfsa25h204w14zzdvk4-python3.14-streamlit-folium-0.27.3 \
  /nix/store/k3d7zrsdbi4bfwg4a1lggs9si0l6cs78-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/vbz2da9jdaf6jzp8b02ywd9xv9kqg59d-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/2agi7v3x44ly108nmz04r59dcx08gqa3-python3.13-streamlit-folium-0.27.3 \
  /nix/store/l0pvlvx2wqs6rhfgf71jr94mq2d7nxa5-python3.14-bsuite-0.3.5-dist \
  /nix/store/jgag3dwac5pzk7cqdd92il084213dkyb-supercell-wx-0.5.3 \
  /nix/store/qm753h9zfq76hkm2csyh9k504xsrgr7p-python3.14-folium-0.20.0-dist \
  /nix/store/aqkssrps418dgil10cqkcb5n1pf3880m-python3.13-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/lvf6h8066jx7vf7n3i378pikqc276sq9-python3.14-lida-0.0.14-dist \
  /nix/store/c3m43jb3g1lry1sswvjxf5ai550cwrmw-python3.13-libpysal-4.15.0 \
  /nix/store/i176r790isxsx0kawk02kkrs0dxn6cv7-python3.14-libpysal-4.15.0 \
  /nix/store/ai4cmpc1a91cmj54hv2r59wpv49jnzx8-python3.13-odc-geo-0.5.2 \
  /nix/store/3zavg744rvqb3xvqm879qq0qd0gw1hrd-python3.13-odc-loader-0.6.4-dist \
  /nix/store/2cnp8i2x3rim5x660x64z4ndcmpxxrd1-python3.13-odc-geo-0.5.2-dist \
  /nix/store/kjchwg56a81m2f8lh7xv9g756mb8ambj-python3.13-wktutils-2.0.0 \
  /nix/store/gyk1ijh324vaqnp5nzsqw7l9f82rl32x-python3.13-inequality-1.1.2 \
  /nix/store/z129sn4w8cyza8qk924cbsysr3lwl87m-python3.13-folium-0.20.0-dist \
  /nix/store/jarf5ypzwjw50wk30wdkjbgjg0ly8l5s-python3.13-geoarrow-pyarrow-0.3.0 \
  /nix/store/5jdw52vj82rq6kj2c7wmaszf9plfhzhb-python3.14-bsuite-0.3.5 \
  /nix/store/ahwnmwz056hd021dkaiwaz14qb024lpg-python3.13-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/c7hf1v9ybsysjacbnf12sm1as00174q1-python3.14-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/vpgscka07sn2517gfchxi3a2i546xfm4-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/zqz9gww339if4h3acq9lj1924qc4x04m-python3.14-overturemaps-1.0.1 \
  /nix/store/ndg7fwxf1h50pg7jv5n6dip6jrr0kigi-python3.13-osmnx-2.1.1-dist \
  /nix/store/m7cixx74y2qwhqhg4c7lk13xixa6h1jy-python3.13-streamlit-folium-0.27.3-dist \
  /nix/store/7mqf56v4z8rcviinj52rnrv3rylbww3n-python3.14-overturemaps-1.0.1-dist \
  /nix/store/fdfsh67n1z5h3sfaqfcirx7s7v4bdadx-python3.14-odc-loader-0.6.4 \
  /nix/store/k8sgf48r7la124mf00j8ylny8c3ygqxc-python3.13-lida-0.0.14-dist \
  /nix/store/ximc6sravk7dps74n3lmq9x54ml8mypv-python3.14-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/zqibhawrqpl93ypjqijvivyd1d2yms2q-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/w0ah40rq7sb2fpmaiwhmhd65367jwiw3-python3.14-geopandas-1.1.4-dist \
  /nix/store/40ymgn3aivmqp2hv191dinndvla0nv9y-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/wibrcgjlhd7pq9hw9xp2hxi1i61jnm3y-python3.13-geopandas-1.1.4-dist \
  /nix/store/bljvvs6hyvx316x255vh2byayf03zwby-python3.14-plotnine-0.15.7-dist \
  /nix/store/vxwjs48gcfvpkmqk5k4hb4xgnzv8qb6g-python3.14-geodatasets-2026.5.1 \
  /nix/store/c899vnj8gkpdlk4n51mwzhzd6rpi9lk0-python3.14-inequality-1.1.2-dist \
  /nix/store/n1556315lfqlz7cdsz7isb5blr40vss9-python3.14-osmnx-2.1.1-dist \
  /nix/store/d758skzg7d8rwnsd0hzn69x9m53f3r01-python3.13-odc-loader-0.6.4 \
  /nix/store/sdvyigccr2kf3imrr4zsv03dp2fzysn6-python3.13-momepy-0.11.0 \
  /nix/store/7kccmg0y6pn866hjg4qvlykr51yh68hv-python3.14-odc-loader-0.6.4-dist \
  /nix/store/xwr071rzzyzw400ki9yynlcac71hqvv7-python3.14-libpysal-4.15.0-dist \
  /nix/store/h6r0na1lagblsh6hgzm855lxirifwvc6-pyspread-2.4.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/frc9fz16rnml9zf49sfx4np6fdd9363f-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/p3s71zyqdbkrjn8ak23zcah3pm0qrbpy-python3.14-msticpy-3.0.2 \
  /nix/store/f2vm6y2krhf5dhjhsgxd2vccd0hp8gsr-python3.14-libpysal-4.15.0-dist \
  /nix/store/s1h1y98pfz53gyv2fkvrnxjdjhhk0vy7-python3.13-folium-0.20.0-dist \
  /nix/store/5dmbkp7hnrmck18kv6l5k7qjjiax4ai6-python3.13-geopandas-1.1.4 \
  /nix/store/83yw54bcp869cpq8xjn24c7gsm8wq4cl-python3.13-libpysal-4.15.0 \
  /nix/store/jqawx663b6i29jjdgpr1fvwddlrfxhzn-python3.13-libpysal-4.15.0-dist \
  /nix/store/19wmivl086dnr396jsb60vycahyi64hx-python3.14-bsuite-0.3.5-dist \
  /nix/store/4q1y78l3ykdz663bqplnbnvihaq7bk41-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/62lhj8nbxlzbx4sl6y267vg0hp5zhj2f-python3.14-folium-0.20.0 \
  /nix/store/iw9hbgn4jdwr3fjbx8fyg9098fyx61sb-python3.13-streamlit-folium-0.27.3 \
  /nix/store/blhvyvpxyfq8xx84bl0w7h3l73mm1mr7-python3.13-streamlit-folium-0.27.3-dist \
  /nix/store/7vpqfnkjsv7wiwjh599s24z2b5a6qygh-python3.14-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/z2fi047nn05zwrzszx036flqph71gihv-python3.14-plotnine-0.15.7 \
  /nix/store/i4k06yq7c4mi4ccfpm92vg337kad9dzx-python3.14-overturemaps-1.0.1 \
  /nix/store/igfyhx4icr2fgfq0z08bgx0hkm32d75n-python3.13-msticpy-3.0.2-dist \
  /nix/store/4c3l2rp6qngc9l2zklr9hzph8sidaxzd-python3.13-odc-geo-0.5.2 \
  /nix/store/l4i7rqnr2xkfnkzf571q1qdxfxch5i4b-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/3b3lfs3pazl0bx6yz6ykb7s86n80m6by-python3.14-odc-geo-0.5.2-dist \
  /nix/store/pmcs9jipyic3b934k0gqgs72vhflqgi7-python3.13-wktutils-2.0.0 \
  /nix/store/rdlqdiy8d1dv187mjhbhfgyxv5bbffbp-python3.14-osmnx-2.1.1 \
  /nix/store/gyrjxxxwasykyw9gpmhf6bi5kbjqsf7x-python3.13-inequality-1.1.2-dist \
  /nix/store/4ww7snayd8zk9m3s7bd5gi7fvdcbdr7q-python3.13-folium-0.20.0 \
  /nix/store/fy06b59wrwz3yx6hrjpsj53mhjqkjl5l-python3.13-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/xpyzr00wyh2v19lv4rym2q2vxm9sd8fp-python3.13-msticpy-3.0.2 \
  /nix/store/izps2ragvqsjh9pbbk34qhm27pz68f2r-python3.14-mapclassify-2.10.0-unstable-2026-07-20 \
  /nix/store/k4gny2zybszdjzin3dzygi6ynrd44pac-python3.14-streamlit-folium-0.27.3 \
  /nix/store/81rc5c68pvxpmhgvr1l9lyn0ly3014j9-python3.13-mapclassify-2.10.0-unstable-2026-07-20-dist \
  /nix/store/awhggm2xb232lgzbpaq1kg2ycpixllpy-python3.13-wktutils-2.0.0-dist \
  /nix/store/0kvy91zqrci84ppikgji40802bwhbbca-python3.13-inequality-1.1.2 \
  /nix/store/6gl6bgk2krg4kbkljkq56z03zm0v0ss0-python3.14-streamlit-folium-0.27.3-dist \
  /nix/store/dywif71k2dn3j20n40083mlbb57ngypx-python3.14-wktutils-2.0.0-dist \
  /nix/store/kfqxh3ch528ihazlgic9l44c7y83d14g-python3.14-odc-loader-0.6.4 \
  /nix/store/3x1bi4043pp33d6wdcp3cgji2jka8qvi-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/r1mzr219kzwrsb3v2x3l2m30pd96idfc-python3.13-bsuite-0.3.5 \
  /nix/store/gl9i1pv321bjkw69zbxxfwximp4s794r-python3.13-odc-loader-0.6.4-dist \
  /nix/store/2dzs85w3q1d99k8swy22kvpvpgy164jh-python3.14-plotnine-0.15.7-dist \
  /nix/store/lwwwy35v6lnkz0qg781gjrci3m9pa6jk-python3.13-osmnx-2.1.1-dist \
  /nix/store/ml53j25cr5l3agwgf7cvpdyidjx3fi57-python3.14-odc-geo-0.5.2 \
  /nix/store/cy91rzd0ykdi97xamv3axl6g0sx6dp97-python3.13-plotnine-0.15.7-dist \
  /nix/store/97gfgv3797qj3pn767mhak6njjcy113n-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/7lvl5mxfk3lsmzcrf8g120g004ams4ng-python3.14-bsuite-0.3.5 \
  /nix/store/qda3jgngq0g2va61bp51bqvmxr5jpjm5-python3.13-bsuite-0.3.5-dist \
  /nix/store/8mvqvph976kj15w4ck4a9ygnvlgf5p04-python3.14-folium-0.20.0-dist \
  /nix/store/9dm38mz013arvcmjv5xjqvi374fy3kff-python3.14-geopandas-1.1.4 \
  /nix/store/9y18444hgdr0dc20lffsrrn5v4sjs2cr-python3.14-overturemaps-1.0.1-dist \
  /nix/store/b7d6xi5rb2b56bil1jy1ls5a0s81szsi-python3.14-wktutils-2.0.0 \
  /nix/store/83f3nk1p33anssl0c063m0nwb1jpdz16-python3.14-momepy-0.11.0 \
  /nix/store/4pwqs7adn8csxaalj10rl4lxbfkn75vi-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/6gy8v4fqzrrc9pks20vj3bvlpkk33xz6-python3.13-geodatasets-2026.5.1 \
  /nix/store/ifry5vqxn69xak4pi29r2dfbvn2gbq0m-python3.14-odc-loader-0.6.4-dist \
  /nix/store/m1swkmidazqhj133v0halnwc693syzqv-python3.13-geoarrow-pyarrow-0.3.0 \
  /nix/store/x896hs9wxiw1dhilc9ivxsyc6dm27izf-python3.13-momepy-0.11.0 \
  /nix/store/ab3khj6p69sl2f66n6ir4ywkc5janq78-python3.13-osmnx-2.1.1 \
  /nix/store/s6kmraxaj2wqax8nvwmf6sh93h5gd1v6-python3.14-libpysal-4.15.0 \
  /nix/store/c813zncc2alpbpvpdsypyajki121ndfa-python3.13-momepy-0.11.0-dist \
  /nix/store/0m9hc9sm1v7z2k6kg80nhblha7kxmcmd-python3.13-plotnine-0.15.7 \
  /nix/store/3bdjv1da424102b8q6l48b7jf6ligxnf-python3.14-momepy-0.11.0-dist \
  /nix/store/k3w9v1bvmc6fw9iqrmdlhshr78flk3ky-python3.13-geopandas-1.1.4-dist \
  /nix/store/fm28i294xgsajd1ajmml8i90pzw0zwba-python3.14-osmnx-2.1.1-dist \
  /nix/store/qlmhqxv2i7nrvi100bhhgbb6wb9x7ccq-python3.14-geopandas-1.1.4-dist \
  /nix/store/7bd0gazl6cifhzzjbdb9xcvbfxzy67ba-python3.13-odc-geo-0.5.2-dist \
  /nix/store/2r803ik2si3psi1h74qhzmwzspfbsgxr-python3.14-inequality-1.1.2 \
  /nix/store/g1vsb8aa82imng4jildvl3nkjgz56vfx-python3.14-geodatasets-2026.5.1 \
  /nix/store/3w63khdihawq86gzr6ka4a46r8v42p3m-python3.13-odc-loader-0.6.4 \
  /nix/store/4zl70kqdancrxh9s12jcpwvzh9al17ia-python3.14-msticpy-3.0.2-dist \
  /nix/store/19ss6lhfznc2lshy6kkp0ldb5lrmrn5h-python3.14-inequality-1.1.2-dist \
  /nix/store/356ljrfq7g8aw0fz8ls8ygx1m0zpi7hq-python3.14-geoarrow-pyarrow-0.3.0
```
---
### `x86_64-linux`

  :x: 11 packages failed to build:

- fittrackee
- python313Packages.crawl4ai
- python313Packages.geoparquet
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.crawl4ai
- python314Packages.geoparquet
- python314Packages.odc-stac
- python314Packages.pandera

  :white_check_mark: 40 packages built:

- cai
- overturemaps
- pyspread
- python313Packages.alphashape
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- fittrackee
- python313Packages.alphashape
- python313Packages.crawl4ai
- python313Packages.geoparquet
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.alphashape
- python314Packages.crawl4ai
- python314Packages.geoparquet
- python314Packages.odc-stac
- python314Packages.pandera

  :white_check_mark: 38 packages built:

- cai
- overturemaps
- pyspread
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.alphashape
- python313Packages.geoparquet
- python313Packages.odc-stac
- python313Packages.pandera
- python314Packages.alphashape
- python314Packages.geoparquet
- python314Packages.odc-stac
- python314Packages.pandera

  :white_check_mark: 34 packages built:

- cai
- overturemaps
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.streamlit-folium
- python314Packages.wktutils
