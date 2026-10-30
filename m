From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-caching: 2.5.0 -> 2.5.1
Date: Fri, 30 Oct 2026 07:44:10 +0000
Message-ID: <580388.c6517605263@nixpkgs.nixlore.dev>
In-Reply-To: <580388@nixpkgs.nixlore.dev>
References: <580388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580388#issuecomment-6517605263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580388`
Commit: [`a8967d0fb6984ba256be5230a00688669afaf5e2`](https://github.com/NixOS/nixpkgs/commit/a8967d0fb6984ba256be5230a00688669afaf5e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8967d0fb6984ba256be5230a00688669afaf5e2..pull/580388/head))
Merge: [`9e649e24d86ba8ed0b8a3a1c9d12a6e7e846e81a`](https://github.com/NixOS/nixpkgs/commit/9e649e24d86ba8ed0b8a3a1c9d12a6e7e846e81a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012083970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/as8hnbrba9vk0c19w39yi9n2c00rsnps-python3.13-captum-0.8.0 \
  /nix/store/f11b8qc4cnwira334k04x1jawcdcvxw6-python3.14-flask-dance-7.1.0-dist \
  /nix/store/w0yaw7f4a7h4zz64q84iyljnrb027fk9-python3.14-nipap-0.32.7-dist \
  /nix/store/yacnirv0ipkkpxk2s6v2c23f6j1sl8qk-minuspod-2.98.2 \
  /nix/store/yx3zdkkq4iicj44n1d8x1pr46ll972q7-isso-0.14.0-doc \
  /nix/store/qybis0prr089dif8ybjj348dy6yx0ivp-nipap-www-0.32.7-dist \
  /nix/store/zg88hv5iqa884am9wq5mqksrbm34jpbi-python3.13-flask-compress-1.25-dist \
  /nix/store/3jmfjqad3gj55q4hkwz4nrj8iqrbpvsw-flexget-3.22.6-dist \
  /nix/store/6q37y1fyxrrm62ahvqqldxgkgc1n4mf0-python3.14-flask-compress-1.25 \
  /nix/store/ijjw2rqmnp96jk3a35ic8ngr6ss5lw5q-isso-0.14.0 \
  /nix/store/blrwfrpijd2fv62yn6f9ai3clnfn61qz-python3.13-flask-caching-2.5.1-dist \
  /nix/store/k2r0v02hm4rbwp5x4wbcd0m20wy6w4lk-alerta-server-9.1.0-dist \
  /nix/store/x5ldhlvhqwpyzz6r868qirk8maadpapp-pgadmin-9.18 \
  /nix/store/4llxa4iica4ch40r1wxryzq21drv9n7q-python3.14-nipap-0.32.7 \
  /nix/store/47jv31z896ixw77h4x99fwkaknpg46q9-python3.14-captum-0.8.0-dist \
  /nix/store/drbhy2v0fp5pcd574azgh62g7gh4fkhf-pgadmin-9.18-dist \
  /nix/store/74shh549gycn5qp0ah0zyl858b08yahq-vwsfriend-0.24.10-dist \
  /nix/store/460h644l7gczc2jkgywyj5ajwphxsy25-onionshare-cli-2.7 \
  /nix/store/4s4fdj4bw6ha1q46b5027c1ws569r0p2-gdbgui-0.15.3.0 \
  /nix/store/za6r86awbbyvj142fn253ki84gpxm4cz-changedetection-io-0.53.6-dist \
  /nix/store/84fvwx29c4sb742gp2lq0rjnimbpm47y-gdbgui-0.15.3.0-dist \
  /nix/store/y5qrd5l9vkyv0262q3lxmpqwzardrsvn-python3.13-captum-0.8.0-dist \
  /nix/store/k1dga4wlf5clcvg31l8k4f829glbdicp-python3.14-nipap-0.32.7-dist \
  /nix/store/v6z6fivp26vz1rzm0jj4ipycl6sykzm1-onionshare-2.7-dist \
  /nix/store/93810kck8nhvkdpzyn2gz6615wax9qq7-pgadmin-9.18 \
  /nix/store/ck2cd76zfgkilzyib66bfyrldpn37az3-pgadmin-9.18-dist \
  /nix/store/c8lb8jwc0m2g8nlb36gwymkzczbhnxzl-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/cwdili3d7l8p8fbn6n5ck84kfvanw7v0-python3.14-flask-caching-2.5.1-dist \
  /nix/store/i3yp8dnjj413z2q9k2nhfhplfxhra0mz-vwsfriend-0.24.10 \
  /nix/store/10s4jw373qnszagfzar5r6251vzj7yq5-python3.14-flask-compress-1.25-dist \
  /nix/store/6n5rz0xzmmqz8igplxhqg6zg96wrfgsg-python3.13-flask-compress-1.25 \
  /nix/store/10qniribzybfh9idsp8c3qslp2a7hlrb-onionshare-2.7 \
  /nix/store/rsvzmfjsybvmbsjj6rc41p27mqcblgii-isso-0.14.0-dist \
  /nix/store/m526n46shq4kci23s8kvh2z2hshni6i2-calibre-web-0.6.27-dist \
  /nix/store/bckz254dyi6pix5incvf7vnbs8npndg1-python3.14-captum-0.8.0 \
  /nix/store/c3zj7mxh8k1iv5ma1r3mbnsylyq1s5c5-python3.14-flask-caching-2.5.1 \
  /nix/store/mz13s540f66l3w5acydzhpm1qcwpl05c-calibre-web-0.6.27 \
  /nix/store/bnz3d3rc0i8jmxk0wrd2xlyg86xq4h1b-python3.13-nipap-0.32.7 \
  /nix/store/3mwlsl6jii8ch9zk2ncfiyzi7scmdml7-flexget-3.22.6 \
  /nix/store/kbbc4iw4c0ihh0i9b0j3snyzx8aa4fns-python3.13-flask-dance-7.1.0-dist \
  /nix/store/wzn1w2yvblkcwyxkidbpnz4sqrs3w0hb-python3.13-nipap-0.32.7-dist \
  /nix/store/rh5jnj27j2jl1zk4cam9r07x6s20apjl-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/2193bwfxshnc6mywc6djqalz7jkdjhiz-python3.13-flask-dance-7.1.0 \
  /nix/store/46viks9skrrxwsrihhjnq21vd27wbkkl-nipap-www-0.32.7 \
  /nix/store/l36ydd9y3grji38z1p6lc97ggc6q0d2a-python3.14-nipap-0.32.7 \
  /nix/store/vg3f64xp3fdli90siwz18gnbnfj2l40c-python3.14-flask-dance-7.1.0 \
  /nix/store/lhg13wvdqyipn39ca378hddl78459j3m-onionshare-cli-2.7-dist \
  /nix/store/6qf2rb96d9lsa5jzhhbx6r5iikwbpz1v-changedetection-io-0.53.6 \
  /nix/store/f2fdd1x6krbw2yxx9b3dia048315r65z-python3.13-flask-caching-2.5.1 \
  /nix/store/9g1pr0kkqpnxh3r29jshbw725vvd39ki-alerta-server-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhg2d8pdk4ifws50pd7m06drvl9fqbqh-python3.14-nipap-0.32.7 \
  /nix/store/z7wibpbl114jyd03i6sdkzhj0b09bsyl-onionshare-cli-2.7-dist \
  /nix/store/ad708kzgrmyflry89srsc4qy1vvw5015-python3.13-nipap-0.32.7 \
  /nix/store/cydi124d439a0x9hyi3lxf4dw7hs6qy8-pgadmin-9.18 \
  /nix/store/vbzayjp3ihrxlxzplxygvpbw97flkmgm-python3.14-nipap-0.32.7-dist \
  /nix/store/8cvyq4yky8k115kzbl5q25dj0cavc1rn-python3.14-flask-dance-7.1.0-dist \
  /nix/store/6a90yd2k56vkixbs29inpi7giv9pwa0l-python3.13-flask-dance-7.1.0-dist \
  /nix/store/67q7m17p7sg20m5sjzj5qq5v4kc422y3-onionshare-cli-2.7 \
  /nix/store/90m7bia9b0vrfhgji2lq8divf1nk37a5-python3.14-flask-compress-1.25 \
  /nix/store/d9l3l0n7fnblqs27830hiws8fsanxmnd-pgadmin-9.18-dist \
  /nix/store/p90gmprrhnyj908l9am4dclrdaxzk8cv-onionshare-2.7 \
  /nix/store/f7c3cpnx7z6pdsclna5m9y2fdxlmmg7c-isso-0.14.0-doc \
  /nix/store/5m9nj2dhfbkz8kgr2c73cxj4455hbxgp-python3.14-flask-caching-2.5.1-dist \
  /nix/store/fdrs2zjxxrdl32pnb48fb02crmxcpbwn-calibre-web-0.6.27-dist \
  /nix/store/gixlbk6alyklm6mpbrlgmnsx9mcq4rld-isso-0.14.0-dist \
  /nix/store/8p9bv8xlsgb9lzw83dsbrzix84c61vsy-calibre-web-0.6.27 \
  /nix/store/f6f4qk85w8gjg69j2sbk776gj763z3sj-isso-0.14.0 \
  /nix/store/qq4dyvzkk0a51hvwx8xhv0m3j9mw9j0y-python3.13-flask-compress-1.25-dist \
  /nix/store/b5w8gsm5vg3xfnvkl98rfz2sj6cv6ml9-python3.14-flask-dance-7.1.0 \
  /nix/store/krdjllq8fcabv4jbfjak5625ia8vmm04-nipap-www-0.32.7-dist \
  /nix/store/klix687lw483qpravxjbv7700s4jyvsy-python3.13-flask-dance-7.1.0 \
  /nix/store/73whkw7mj5dybfqknwijfzq30zfya2yc-flexget-3.22.6-dist \
  /nix/store/6mfp68nv029gpc3s882rxn77fnfiiaz6-python3.13-flask-caching-2.5.1 \
  /nix/store/kd2797xk46m4aynzpnp68mpp5mi6wl4q-changedetection-io-0.53.6-dist \
  /nix/store/66vnx3z32cpc2cj1qr1cvyqpdisbprqf-changedetection-io-0.53.6 \
  /nix/store/kq4rgx7npvqz762mrdjafvpg5qzk3kk6-gdbgui-0.15.3.0 \
  /nix/store/dprq4wb5s4bl6crizvidszcg5yxg7060-python3.13-flask-compress-1.25 \
  /nix/store/h7p71b2wg2aqvl85hga4ywnfw9bhm3qn-pgadmin-9.18-dist \
  /nix/store/ka5qfdgydf4njvb44v6agx3cb8v2id39-vwsfriend-0.24.10-dist \
  /nix/store/rrx07chkczxa7917c1hsq7r05flwa7ky-vwsfriend-0.24.10 \
  /nix/store/d1ybgrgf9zjjxj2j48wwnnyvq9z90g5l-python3.14-nipap-0.32.7 \
  /nix/store/kfypr8yn1b2f4sh8qw4sgsbk6wmcvhri-python3.14-flask-caching-2.5.1 \
  /nix/store/9bz32zbm8fx4fasix3af653fhjd74s3h-flexget-3.22.6 \
  /nix/store/9fy99v1714vzskf8db3390ghsvp5za28-python3.14-flask-compress-1.25-dist \
  /nix/store/ijwy1288jl3349qsp7klh5w9bqjkay71-minuspod-2.98.2 \
  /nix/store/wq4xic1rb09lxkz3n5q47506zjyc1xrg-gdbgui-0.15.3.0-dist \
  /nix/store/wbm34lj9j33kfir2a1znfx9icgb15im4-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/c81zqn03kj7909nkyn3gx9pv4pwrczv1-onionshare-2.7-dist \
  /nix/store/mjknrp77lcwf8zd917azzhf0gfsjdjfm-pgadmin-9.18 \
  /nix/store/pacw299qy9307s9d5k2hdlaxdlzd5byr-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/9rgilb24z484r2iiqpyi4iv8h3q2ypim-alerta-server-9.1.0 \
  /nix/store/xkxdq62pv3wwpvzslg8q763pzndw3rk9-python3.14-nipap-0.32.7-dist \
  /nix/store/z1h92vgj6iyp8j5zazgk2lgpgzvyv1m8-nipap-www-0.32.7 \
  /nix/store/a1fb82vz2x3cci2fjaabb4cjqk7wjzka-alerta-server-9.1.0-dist \
  /nix/store/knp5ripyp4sdv9h3jbswih0qmiijm81v-python3.13-nipap-0.32.7-dist \
  /nix/store/38b04rjm536h54s8d7rfvs4ar1q72z0y-python3.13-flask-caching-2.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4q14wy4qndr47z5yc5cdqak1fl9a0bp-python3.13-flask-caching-2.5.1-dist \
  /nix/store/6xwsbcip787df0yz18yc5amdi7pravp7-alerta-server-9.1.0 \
  /nix/store/bg22j7slzyppvmhqn0b3lg4srrbfr6c8-python3.14-captum-0.8.0-dist \
  /nix/store/6pzqnx9456yhj5ph2qckgwnil3nihqgm-gdbgui-0.15.3.0-dist \
  /nix/store/jppbn7pdnhy8zp9nb41vsp88gl9jf906-python3.14-flask-compress-1.25 \
  /nix/store/6wl7n63k6kjgzpccf95b23g660yhc690-python3.14-flask-caching-2.5.1-dist \
  /nix/store/rs88jbxln61yc8d3n94yfyjp6wvbr49h-python3.13-flask-dance-7.1.0 \
  /nix/store/kvimb9ywd5phc44awpnssc9rv843q4dw-nipap-www-0.32.7-dist \
  /nix/store/9yfqrmq0iwrz4b9y723rsfdasj5m4h2z-python3.13-flask-compress-1.25 \
  /nix/store/j8hz55l4ap0i1sni52y6sz8142agmakj-python3.14-flask-caching-2.5.1 \
  /nix/store/pifhh974ci86mj6v8wyq2wfdqsdbkvdm-python3.13-nipap-0.32.7-dist \
  /nix/store/vfp0q0cm1g86rgfwjbl6lw9gygwl1c4h-python3.13-flask-caching-2.5.1 \
  /nix/store/wizw0r2f3syfvqx5ywxwg91rsx603zq7-python3.14-flask-dance-7.1.0 \
  /nix/store/diqrjs49nyfbxiwqk9my519dww4m20m4-python3.13-flask-compress-1.25-dist \
  /nix/store/91wbdz7qs8ai91h3r7v90gvrsqpvlnlc-prometheus-borgmatic-exporter-0.6.1-dist \
  /nix/store/6492v39cr1nhz8a9xz30vj9lna67h44g-nipap-www-0.32.7 \
  /nix/store/r92vmqx2mz0andvp3c18903m3h54v2f0-python3.14-nipap-0.32.7 \
  /nix/store/v62cmk12dxrldkqh4bfvyy8bjl9fnhzy-python3.14-nipap-0.32.7 \
  /nix/store/858akx1njshn12hv3in52ic17k8y20wb-python3.13-captum-0.8.0-dist \
  /nix/store/cb2b3p0y8ccgzkqfiw9bdpga32klxd7z-changedetection-io-0.53.6 \
  /nix/store/wpr3by1cc1lh0wqky3d8hn5lqxp9ass9-isso-0.14.0 \
  /nix/store/9yvgkqnnnv1ylracwbrndip85ngs9bjy-python3.14-flask-dance-7.1.0-dist \
  /nix/store/9an1yn5p3znbn1vy4j8iay1nlr81392l-gdbgui-0.15.3.0 \
  /nix/store/7w1b0fivc2yl72j5hj9lfi7w9rlaf9n3-calibre-web-0.6.27-dist \
  /nix/store/w4jna1n86vmq2qbh9bckrjgl7vj6m0sf-python3.14-nipap-0.32.7-dist \
  /nix/store/1fnx5p4zb75svqvp64ryznwngli0dnkm-changedetection-io-0.53.6-dist \
  /nix/store/kx5vn3vzznz86d519cdlh691xcz23lvi-python3.13-flask-dance-7.1.0-dist \
  /nix/store/dsxhrj347s5ixbg03syvl4hdvsvfrsid-python3.14-captum-0.8.0 \
  /nix/store/g8r89476a6a7gbhbqnnffmr2gjzasx55-calibre-web-0.6.27 \
  /nix/store/7wcfcg8lbran4vlsq1b4bqy87qz4ndry-vwsfriend-0.24.10 \
  /nix/store/cw524l2651rp59zvksp2vnbpvlr8cp7z-isso-0.14.0-dist \
  /nix/store/8n51q81axzkg9qviryil0y2f2q06g8hn-alerta-server-9.1.0-dist \
  /nix/store/iy2p4240vk5lzdp4j1rf9gnac1gvv3jc-python3.13-nipap-0.32.7 \
  /nix/store/xpdlk16i1z9nhz0rk1yfxsgyz7ijw37z-isso-0.14.0-doc \
  /nix/store/2093hgjlm5k3w654f32pssccmw9z6vn7-python3.13-captum-0.8.0 \
  /nix/store/vmfz9j3mkynfcs4hjk40yz8qxf0cz4p3-prometheus-borgmatic-exporter-0.6.1 \
  /nix/store/79f473zffh6z3qjn2i1cc5pral7ppx38-python3.14-flask-compress-1.25-dist \
  /nix/store/0i55ijaq9b93wv4z1zk6dg533lldcihm-vwsfriend-0.24.10-dist \
  /nix/store/55ms1in003gvg6ax9p7myzbgm499x8jc-python3.14-nipap-0.32.7-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- archivy
- canaille

  :white_check_mark: 25 packages built:

- alerta-server
- calibre-web
- gdbgui
- isso
- changedetection-io
- nipap
- nipap-www
- onionshare
- minuspod
- onionshare-gui
- flexget
- prometheus-borgmatic-exporter
- pgadmin4-desktopmode
- pgadmin4
- python313Packages.flask-compress
- python313Packages.flask-caching
- python313Packages.flask-dance
- python314Packages.captum
- python314Packages.flask-caching
- python314Packages.flask-compress
- python314Packages.flask-dance
- python314Packages.nipap
- vwsfriend
- python313Packages.nipap
- python313Packages.captum

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- archivy
- canaille
- python314Packages.captum
- python313Packages.captum

  :white_check_mark: 23 packages built:

- alerta-server
- calibre-web
- gdbgui
- isso
- changedetection-io
- nipap
- nipap-www
- onionshare
- minuspod
- pgadmin4
- flexget
- prometheus-borgmatic-exporter
- pgadmin4-desktopmode
- onionshare-gui
- python313Packages.flask-caching
- python313Packages.flask-dance
- python313Packages.flask-compress
- python313Packages.nipap
- python314Packages.flask-caching
- python314Packages.flask-compress
- python314Packages.flask-dance
- python314Packages.nipap
- vwsfriend

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- archivy
- flexget
- onionshare
- pgadmin4
- pgadmin4-desktopmode

  :white_check_mark: 19 packages built:

- alerta-server
- calibre-web
- changedetection-io
- gdbgui
- isso
- nipap
- nipap-www
- prometheus-borgmatic-exporter
- python313Packages.captum
- python313Packages.flask-caching
- python313Packages.flask-compress
- python313Packages.flask-dance
- python313Packages.nipap
- python314Packages.captum
- python314Packages.flask-caching
- python314Packages.flask-compress
- python314Packages.flask-dance
- python314Packages.nipap
- vwsfriend
