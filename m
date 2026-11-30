From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-abstractions: 1.18.0 -> 1.19.0
Date: Mon, 30 Nov 2026 09:21:01 +0000
Message-ID: <595452.c7274082455@nixpkgs.nixlore.dev>
In-Reply-To: <595452@nixpkgs.nixlore.dev>
References: <595452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595452#issuecomment-7274082455
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595452`
Commit: [`240f156e31f1ac7005ec9f176690775a68d44722`](https://github.com/NixOS/nixpkgs/commit/240f156e31f1ac7005ec9f176690775a68d44722) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/240f156e31f1ac7005ec9f176690775a68d44722..pull/595452/head))
Merge: [`d54408cd3a6cf593459376949fe2d63d1cd98aa0`](https://github.com/NixOS/nixpkgs/commit/d54408cd3a6cf593459376949fe2d63d1cd98aa0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384263704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47n77vxrrlg0lawj4hp6biqmdxh653wa-python3.14-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/b1k37lrmkjxng2cb63w9zb70j7pp3hbz-python3.14-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/nyax3rqh339qss3f977lsks7307r7p0w-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/wv4ijlphcgn9cvvln7x20isympijrhpi-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/0k8b3d7r2zp5z3117036a5x31jwwrrd3-python3.13-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/7k5abx3f3hr0wcx036kigrw45j00rjmy-python3.13-msgraph-core-1.5.3 \
  /nix/store/2dn8iqkk0vaa7yi7lfqf1jmw6v2rpb7c-authentik-2026.5.6 \
  /nix/store/phzmjh4l2d2sjj07wbz6xf61iiqigcy7-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/43lpqsp7yr9wiflbc6dmxnz6n7z2izwj-python3.13-mailsuite-2.3.7-dist \
  /nix/store/x1np87hh3r3l67wm6yi6zq5n3959jc2i-python3.13-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/vvw2dsai3fa4lzbir6f0smbwg3jd726f-python3.14-microsoft-kiota-http-1.18.0-dist \
  /nix/store/dlkr8k6jx222dxgcyq6q2pl16rc3nva6-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/y2byvv3plk8nb125sddpcm8d074853id-python3.13-parsedmarc-11.0.4 \
  /nix/store/c3d7hrnma5r4kgdpfl43jynf1ga3qvbm-python3.14-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/w58q1nrzh556hdqpx35lsxnw7658d0cs-prowler-5.52.0-dist \
  /nix/store/xl2p0j82xm0wgpx63spprv6sma3vbgba-python3.14-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/vm0n3zx0bn8gpx3crkvh5vzd202p62sp-python3.14-mailsuite-2.3.7 \
  /nix/store/w4gcsh7z48qzjkvbp3cjnvblpkn59x1n-python3.13-microsoft-kiota-http-1.18.0 \
  /nix/store/mr9racpsprjpawl9jhaicy3bys8vla3b-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/xmr22niwzxvqfswxsdq2sjzhq3jzkq4p-prowler-5.52.0 \
  /nix/store/352b7braw1jrd1n1h5x43dj0ldaxp7pm-python3.14-msgraph-sdk-1.66.0 \
  /nix/store/220sl4qglqy8lb169vpvpmpbvkv298yw-python3.14-microsoft-kiota-http-1.18.0 \
  /nix/store/fhlkl4fxggsfwwg8gmfid53ksdmxfblh-python3.14-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/p6kpcddc6lsbdqx094vdhihfk6kpw21r-python3.13-microsoft-kiota-authentication-azure-1.18.0-dist \
  /nix/store/0m3ca5lj2rsfdilkb6gc4n1r9bmgn0z6-python3.14-msgraph-core-1.5.3 \
  /nix/store/699wcpdg1a4nk5waaiqq15wq7p34qlfz-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/nab1fzdihfbxk00wwa7ap7ry8sg7s6zv-python3.13-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/dd5h1br565wznwgah2d9m9nvvqig4m5m-python3.14-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/m32ppfa1p71bsc2clp4i5cf52kjibm31-python3.14-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/lg626a198v0rxp3r3nyhhf0wabk1ihc3-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/g4mm1g1m166pj5cgwrkzb2hxagmkc5ga-python3.13-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/rn2n8wkxfpv8zcxhxyiq4nyxlr4v7s4s-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/16vl3r79cb2b2yrx7xbgi7a0z001wq6m-python3.13-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/45n9f697hasygsricmvv28hls81g9ny5-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/sicf3rpiwmmd250c3wz9aicjdv2i0da8-python3.14-parsedmarc-11.0.4 \
  /nix/store/hcn3m0jrq2m6q1ikksw3i6waxw7hm8gg-python3.14-mailsuite-2.3.7-dist \
  /nix/store/z79bpmcrpkmmzv9fsrd493dl07w6mdgw-python3.14-microsoft-kiota-serialization-json-1.18.0-dist \
  /nix/store/g482qv9q14xzn103a0iq7c18bypx1djc-python3.13-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/spkly58m6h0gbrrwilffq1ckaphas6ks-python3.13-mailsuite-2.3.7 \
  /nix/store/625vy8bqb7j97c64q11vc28sa32nb5p6-scoutsuite-5.14.0-dist \
  /nix/store/zmrpvqccg99i14ghb3nj8qavimhnxpfp-python3.14-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/ypaw1nflw392ffy3bag4gimiz87vaq5v-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/w0vsyvxr2qq8g88mmvpqfma8jdvraj3h-python3.14-parsedmarc-11.0.4 \
  /nix/store/4p24pxl7fmn7ddzbc2ql3jkikyhjzw40-python3.13-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/qk6ma5q10yjpz6c7lxnp4zvhq0syf9xc-python3.14-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/cfggpa8m1sciwbk2m1fkhqd0w7wabfdi-python3.13-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/34iznkzzb3bs8w0axw8dlpyyaw8pv514-python3.14-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/sggm1pnb5cd141a14gqby6i6797x1mgb-python3.13-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/993g1rk0q8cym47lxwbkh1z5aj0s2mdi-python3.14-microsoft-kiota-authentication-azure-1.18.0-dist \
  /nix/store/5lyqfzbapxhmyddjj7hxlvmrkwygwwqs-python3.13-microsoft-kiota-serialization-json-1.18.0-dist \
  /nix/store/72abrbmmdmdpq1nrz01c0dgcyqr8dnip-scoutsuite-5.14.0 \
  /nix/store/dlx039ivc7vvv7gnrib6n4w3c90dgw7g-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/0z9p3h7jvj32jgr337bsy6hy7a49ikcx-python3.13-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/pgryndbzm9fhagr6mby2vjwd4jz8sv4i-python3.13-microsoft-kiota-http-1.18.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xq7h1m7xzv4iwg2if1ly2grjmal79vjb-python3.13-msgraph-core-1.5.3 \
  /nix/store/n7r0h9msvl2wi6nsh2bm2g05z2wj0ypx-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/3jm4irqjpsy6bwmw9wh84vwk5fhgra02-python3.14-mailsuite-2.3.7 \
  /nix/store/fzzgxgyph8k234l8wv84xxxfk364kzl0-python3.14-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/0lz31914mfk78032jzyaqzvps4q80xfz-python3.13-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/xlr55daq8ml0kxw7zjrnhvd3z1r7xnsy-python3.13-microsoft-kiota-http-1.18.0-dist \
  /nix/store/67p1iq9h2irx2j4yr556dqw6ylp6qgkv-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/2s9nfqsgqw90n962432jy65npagwxl4k-python3.14-parsedmarc-11.0.4 \
  /nix/store/0f8hzwba7xrqcai24wq3255mzpspxcm7-python3.14-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/dgldb8jrvzs5ahd39yka6i1w2g21hv9a-python3.13-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/ixc6f8hf5syy3b7a07wgigkk85pgg6cz-python3.14-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/584birks3m83nfagqr9rx46ji2cr9vyp-python3.13-microsoft-kiota-http-1.18.0 \
  /nix/store/hziy3qb8yn6s7rpm60yjrpkimsky674m-python3.13-microsoft-kiota-serialization-json-1.18.0-dist \
  /nix/store/6554wz1ggmzf1zy5dvfclx4b2wlj2w5n-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/gy0gq177d7md9a3q37ichzphbk378rl8-python3.14-microsoft-kiota-http-1.18.0 \
  /nix/store/q990k42i341hz3z5w6dfxhhkp1sw3v0q-scoutsuite-5.14.0-dist \
  /nix/store/nwlr1i04d11iavkj4ig7mz3vk8x7n98n-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/xfim30k5sb9mnqkmxbcgj8fhl6v37y8l-python3.14-microsoft-kiota-serialization-json-1.18.0-dist \
  /nix/store/d2z4x6hcrkpx7rqz9ihlwnl4xpw8mh2m-scoutsuite-5.14.0 \
  /nix/store/ipvd4k702vg25qwkr6gp6hbnp46l8gfi-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/5pb0q8i7v6n0rhmyw76lvvypw3k190rs-python3.14-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/g1611ikpmjfhmginvipmi1la87bmc94r-python3.13-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/m4dgy7dgjfzklihdg5g7nyvh0fyy1rbc-python3.13-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/7fhflmzdp1ff70rcms0q2qqsq6d8dq6z-python3.13-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/xggcy7g8r09izp33iiajfsacv5ibzc7c-python3.13-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/xjs9flzcfz5hz3kzi8qbgq40impw72z6-python3.14-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/jaz0dvw1pcj9mifgjbsq482f523x5640-prowler-5.52.0 \
  /nix/store/dgmdcpfcxx7ayh9w8i83nz54bxcfs1rf-python3.13-mailsuite-2.3.7-dist \
  /nix/store/4s52zvyv20msj79qyadfjwa5v93h0l57-python3.14-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/191ivsxq5k5xpj72n3yb4gixr0jcqa9c-python3.14-msgraph-sdk-1.66.0 \
  /nix/store/lig9nlwn8xw1l1mshjsal62xf7r3c4d2-python3.14-mailsuite-2.3.7-dist \
  /nix/store/kc8y3fvrvqhdlyxdnwsqqbyc2yddk8kl-authentik-2026.5.6 \
  /nix/store/qnkgirvjnmcw1qxgwv6s26sqpgkwj38k-python3.14-msgraph-core-1.5.3 \
  /nix/store/l053qan1pn8b66kx3818gdb7i7a1avbf-python3.13-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/pv80d5nvdk76yad81cp1lppz0rqzv19c-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/g4m7v7fnsgzj6d7jzb2x7846c7lbp9av-python3.14-microsoft-kiota-http-1.18.0-dist \
  /nix/store/6drda3xb9g9fc7c5qd4rdg7kx40649jp-python3.13-mailsuite-2.3.7 \
  /nix/store/9100x3kqiay7vc7f5bw2d51m1jrgz0xl-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/wpkgzpdzsy3vyypdw44fma4d1ny2kzpb-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/dxcigbvg790400ifn6g8hf0yc5h4p00d-python3.14-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/fgv7sffsa4gbrd35nsiapgi4pid10qx4-python3.13-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/b7bh2i6w3cj4ffvifidmgip208y5ixjh-python3.13-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/y2qz0b813kl7z7lzpfid3nkvy0h8r2l1-python3.14-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/mj5d08693ks3gmnrxip7q0v04yp7pv54-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/vczy459y6myr8vp4p4zjv7fvfl6wm2fj-python3.14-parsedmarc-11.0.4 \
  /nix/store/gv54dnm8gvwh0z4n4wl2p3118swyg7y9-python3.14-microsoft-kiota-authentication-azure-1.18.0-dist \
  /nix/store/jscmirarbzfsvscrx95nnw4pwixvhq0l-python3.13-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/gsy7wyhkkjvlrca3a8ybb1cr2anyak16-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/hl2sk2yyi7q1h9wdkxldxs8lmdlf7wmj-python3.14-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/qxrcmvz9ppaqf3vzqmj4rkwk4c4wjcw4-python3.14-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/rhcayvwjv8drqlr6p7fbi8mx8hzi4x8b-python3.13-parsedmarc-11.0.4 \
  /nix/store/da50irg284pwcjqx1662wqhp5dsa65sn-prowler-5.52.0-dist \
  /nix/store/wl3zy935w2zjxia6admmwxgdl538km7y-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/ar6k7ja00yw52929ah6dbhw0yv3whig9-python3.13-microsoft-kiota-authentication-azure-1.18.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbi2jhzjpg0lqlc49qbxzwxyrj67xdr6-python3.14-parsedmarc-11.0.4 \
  /nix/store/wqmxs7n2x6yizjxdixcmk190d1wrx4fx-python3.13-msgraph-core-1.5.3 \
  /nix/store/l75rf51xg2pwxvvn12vyzwnsk6z6yf2d-python3.13-microsoft-kiota-http-1.18.0 \
  /nix/store/cjdw8jx0d2baxrn2lqw7aqsqkdycmqjb-python3.14-microsoft-kiota-http-1.18.0-dist \
  /nix/store/3z0rdxqaq4ji7s32j523mcsm5gbdz56a-scoutsuite-5.14.0 \
  /nix/store/6rnmpfy1yx6a373n7kmj81aizlag06ri-python3.14-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/fjy42lgxg4a9wfc6vbgnadjyd1dzbss1-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/snpynpkrhmwgnb629pyy9p5zwkjdzpm3-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/g9jvmh2nzk3n5pazgmqrsdddd8kbhs23-python3.14-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/zxhk47znzca1dri8lffpf4pkal5f3776-python3.13-microsoft-kiota-serialization-text-1.18.0-dist \
  /nix/store/q4i1sihxswx8yjxc0kn5mw4hxdlz3kds-python3.13-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/43q4g2djsvabf3n38p33w5jk0vnagfs6-python3.14-parsedmarc-11.0.4 \
  /nix/store/hvv4h5rvnm8lx970pnhi7gax8pg7kjpl-prowler-5.52.0-dist \
  /nix/store/1wmyq75bmgd8dsrxgia2dwa79llm6syv-prowler-5.52.0 \
  /nix/store/8c1w43y0ljqc3hr19cxw6n6ckcc136v1-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/8pqvsghxl8rxgpd8azv2dl4g8r0ccyd6-python3.14-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/m1mbgbwh0dg3zyywfg935i45nkmfy71f-python3.13-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/aafazf3v4bv81crdhwbfm8hcpyjnbjbs-python3.13-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/dx310lppjfwf13fzcri10mf7ycgkxgi2-python3.14-mailsuite-2.3.7-dist \
  /nix/store/giy4palqj9vzzx4r7iwwrayy4fiq0v27-python3.14-msgraph-sdk-1.66.0-dist \
  /nix/store/3hykcqzxncnvbnsj1vvhrrch3m32bk7r-python3.13-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/max7mr3n6i88shmwqb479i00ka51sr5m-scoutsuite-5.14.0-dist \
  /nix/store/j9igq3h58nadvy549fr0jik41j209jch-python3.13-msgraph-sdk-1.66.0 \
  /nix/store/1w9k7gz36x43ryq636m44y5qds37smrc-python3.14-microsoft-kiota-abstractions-1.19.0 \
  /nix/store/3j9xd6hm2q9y0i7ybmahwfibkhfn6l01-python3.13-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/0vza2hqr5qv99n53l71cq5cjz2kmpmjz-python3.13-mailsuite-2.3.7-dist \
  /nix/store/hx52q9zqkd2gvdmvpiqislhbhh5q0a3a-python3.14-microsoft-kiota-serialization-form-1.18.0-dist \
  /nix/store/wzspjgiabxa42wcqhd6c4c9ys5giax24-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/qv8cywhxcn8lfkk83n95l7xvnynd81q7-python3.13-microsoft-kiota-authentication-azure-1.18.0-dist \
  /nix/store/sz9g0wgyxbsgbbyhgaphivcb8a2knyq0-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/qw14b0szphih81wf9q5m17kvrxv53pni-python3.13-microsoft-kiota-serialization-form-1.18.0 \
  /nix/store/nlllqgxf5i5wrkm71h68fawsvqx3920r-python3.13-parsedmarc-11.0.4 \
  /nix/store/hkh3mkpw17h9x8bsfpmzhzj31pbfyhlp-python3.13-microsoft-kiota-http-1.18.0-dist \
  /nix/store/kamycrjrfp0875aim0hpagmg1xpbjjlp-python3.14-microsoft-kiota-serialization-multipart-1.18.0 \
  /nix/store/pbjxvyqjvxkd1d33q217shvdma6vsw4d-python3.13-mailsuite-2.3.7 \
  /nix/store/kxws98sy0id908s49szlxym0mgc0s8nz-python3.14-microsoft-kiota-authentication-azure-1.18.0-dist \
  /nix/store/9vxsiwv03b0gv62wmq9cwpwsrmfvlx03-python3.14-microsoft-kiota-authentication-azure-1.18.0 \
  /nix/store/z1zysahcb5w70zn3ywjis38h5h1j982k-python3.14-mailsuite-2.3.7 \
  /nix/store/n5i1lj58fw56kpqi2cwldq8bl9a8xb2g-python3.14-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/xzhbfxy0jddlmk7pv157l6dmz74r8pkq-python3.14-msgraph-core-1.5.3 \
  /nix/store/j431rnka610p384splygi0yy6g7c0njl-python3.14-microsoft-kiota-http-1.18.0 \
  /nix/store/280kwxv12vvsr4585hsw3fb0awrl5gvx-python3.14-microsoft-kiota-serialization-json-1.18.0-dist \
  /nix/store/fkzg21pimqv0sbz2v84xabg5dsbkhpxm-python3.13-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/caiayah4d5qvckhshf06nc78696f3zws-python3.14-microsoft-kiota-serialization-multipart-1.18.0-dist \
  /nix/store/09axp2j502vsa9v82k3nsajm7wfl1nnn-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/3izyk9ihym6xz5hwqmgcg7y22s47d1h3-python3.13-msgraph-sdk-1.66.0-dist \
  /nix/store/v1627cdlg0320achdd4hzdl4f9shn1jf-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/61yvvddc3bgy67w121ii6hayclvmay6b-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/w58jhs8990psyscjq6mvd6hish1ysm0n-python3.13-microsoft-kiota-abstractions-1.19.0-dist \
  /nix/store/c4s6iza1icdh7wrlyi3ldi9qay2v0nph-python3.14-microsoft-kiota-serialization-text-1.18.0 \
  /nix/store/8ipvwbnd9bx1wi3c66mqs0brn64iy4kk-python3.14-msgraph-sdk-1.66.0 \
  /nix/store/27hl12yibsj55859s9j2krkhf82hcydj-python3.13-microsoft-kiota-serialization-json-1.18.0 \
  /nix/store/3bmxjc6prm02mrlyz16m81f1fifqvzs4-python3.13-microsoft-kiota-serialization-json-1.18.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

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
- scoutsuite
- prowler
- authentik

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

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
- scoutsuite
- prowler
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 25 packages built:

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
- scoutsuite
