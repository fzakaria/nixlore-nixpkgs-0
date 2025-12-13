From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sat, 13 Dec 2025 19:53:39 +0000
Message-ID: <459254.c3649752840@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3649752840
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run a review in GHA yesterday and I saw this on Darwin:
> ...
> https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/20075101633/job/57587284027
> I'll try to run it with the latest changes

Probably GitHub Actions being flaky? Something's up with laravel though:
```
error: hash mismatch in fixed-output derivation '/nix/store/fwnx5fh6mxa3rzzg9qrbcq4bbc4fcgbb-laravel-composer-vendor-5.23.2.drv':
         specified: sha256-/nsfM/5X7lDqKXKy9QdVWolfYJ+MspLwn4HzucMazvI=
            got:    sha256-fQGj673X6Zmm+6jy2WZ8su8zELPlcI6z4u5NbtQ9gAk=
```
---

## `nixpkgs-review` result for [#459254](https://github.com/NixOS/nixpkgs/pull/459254)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459254`
Commit: [`5cd58b8f2f69c2dd2e9432d52f68fb6619e7ac32`](https://github.com/NixOS/nixpkgs/commit/5cd58b8f2f69c2dd2e9432d52f68fb6619e7ac32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cd58b8f2f69c2dd2e9432d52f68fb6619e7ac32..pull/459254/head))
Merge: [`8ea4626ab72dbf8ad0fd5dc61d66976fa64d3ddb`](https://github.com/NixOS/nixpkgs/commit/8ea4626ab72dbf8ad0fd5dc61d66976fa64d3ddb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20195180041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459254-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l7gvmyj5bvj5bmlwh5ppkxlm2aprmwza-adminer-5.4.1 \
  /nix/store/fl5s981jr69jr9qxhk1im53m7sz907iy-agorakit-1.11 \
  /nix/store/j4irw9r6lp5gchqskc7yjy8p4n6yl1kf-baikal-0.10.1 \
  /nix/store/bfffqgrml251r5r0ibwjr18xvl7kbgcw-bookstack-25.11.6 \
  /nix/store/di4hvvhwq8lkfi9i1w4aynnbsakawx3z-composer-require-checker-4.19.0 \
  /nix/store/qb953glb12gmkagbidga14x5734mwxgb-davis-5.2.0 \
  /nix/store/n3rrb7mh3dfr9j6kdgs5a22fwdc4d3lw-deployer-7.5.12 \
  /nix/store/0p79rkfmsycpvy3ai0hw2savqsynk1m4-drupal-11.2.7 \
  /nix/store/zcws4x5k22y889dl4brx9i94m8cmpxaj-engelsystem-3.6.0 \
  /nix/store/qmj1kjnz8z2957bac4gdnn97995x4zf2-firefly-iii-data-importer-1.9.1 \
  /nix/store/vc8l9xi26hmkh0xcr67gcsrqwax617q5-firefly-iii-6.4.9 \
  /nix/store/b2saz7ihpn4djd4hd6sbwws96ak0yjn0-flarum-1.8.1 \
  /nix/store/jqhbw165czg8vjgdpb6ffhrrkvr9c2yz-grocy-4.5.0 \
  /nix/store/0wcfjd7c5zd0adhmgdcnkjnx1m85apws-kimai-2.44.0 \
  /nix/store/lxzzr1pld4a26214rbmkq6v60flb9jsr-librenms-25.10.0 \
  /nix/store/yh74vl8xsylkg08x7b3ydlb1pcvbmg0r-movim-0.32.1 \
  /nix/store/l19la69hi5dv8pvq6lmcmy6d98526gxg-n98-magerun2-9.1.0 \
  /nix/store/6lfarhcmfq6m5rz4r2xz0rs1fr0dv6w2-paratest-7.13.0 \
  /nix/store/kqdv2pl80vp0iiv0r0zfabvw2cz2wdp8-part-db-1.14.5 \
  /nix/store/p7zz75kk9h3y12azyvkr2y6h5wp5hkjy-pdepend-2.16.2 \
  /nix/store/l5qg8l51ignc77iwvgmidj5ia88pn2l6-pest-3.7.4 \
  /nix/store/m50j56m2g47yvgcby10sxf00c30bnhj2-phel-0.23.1 \
  /nix/store/w4yraz15dq42ddxavm6qxs0ibm2kqrsm-castor-0.27.0 \
  /nix/store/657hqh7p8w1hkpnz5nqcxaqnjnqdvvy3-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/1jj0lfx1dg6r3b5rm311y1yr1acmkybj-composer-2.9.2 \
  /nix/store/xafp9ir18wykphra2yv5ivhbls96lmhw-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/snd0qd7n449gwkn6id3hni0ldvlck5gg-grumphp-2.17.0 \
  /nix/store/1v37xdcvysps0w3n8n9n2ln72gx8szzj-phan-5.5.1 \
  /nix/store/5jc4was49c4ip5gkkv72zcajb73w57zb-phing-3.1.0 \
  /nix/store/lcbibn7j6xbwf5b0h2zg82d89in934jy-phive-0.16.0 \
  /nix/store/32cwr20alhdac593mydm4zaql8g6c75v-php-codesniffer-4.0.0 \
  /nix/store/3pr9snkg27nx9r52swazdyhq1jwsp5jm-php-cs-fixer-3.87.2 \
  /nix/store/nj9ay2y8cwhgqz33fqay2bgkcgram2h9-php-parallel-lint-1.4.0 \
  /nix/store/zykdwsk1dagbck3kck2w2j5b7bq80b5r-phpinsights-2.12.0 \
  /nix/store/mz597q38647qabjdzci5y72pmdvn7mdf-phpmd-2.15.0 \
  /nix/store/ijw3iazcn2v9lxbpzsrjxpdmj6q3jb7n-phpstan-2.1.32 \
  /nix/store/47056hyibb9phlq5mywxaay52rhvl0c2-psalm-6.13.1 \
  /nix/store/6sazvd0dp2v6l4sqi1r8cx8cnscjpzpl-castor-0.27.0 \
  /nix/store/9dcjah8s8wi29g91pjg27rry3f88m226-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/gdj4klly7izrxcmfm4564h5zc640afgp-composer-2.9.2 \
  /nix/store/ssv86npj5jn0svj9fy9h8ak9cfh2iynv-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/vyfxakqiwkqja4kid77zyaagi5ab8cji-grumphp-2.17.0 \
  /nix/store/qyzqawkhizvnrz9srz4cgx8kmdr1bq1p-phan-5.5.1 \
  /nix/store/c1p9zyd4lrsv26xg1vnmv1h4zllw8fdy-phing-3.1.0 \
  /nix/store/64nk8x14fb5fm1xq2k5qxb8zx0wwydy6-phive-0.16.0 \
  /nix/store/fkxyzxzbfqr2b004pwnv20zmgm9v39nr-php-codesniffer-4.0.0 \
  /nix/store/242h801ar6iyjpg4qbb4jlrxhs2wci55-php-cs-fixer-3.87.2 \
  /nix/store/n65vfk1z5xjm7v1yvzpr40f4qnd7c1wd-php-parallel-lint-1.4.0 \
  /nix/store/phdlzvgrij0sbk0b6bn1pzlfcbwj27mv-phpinsights-2.12.0 \
  /nix/store/gfqp2cw3021kcba19pf23m701l1ylyjn-phpmd-2.15.0 \
  /nix/store/a4sk1s2c86gdp0b2dv1ygpf73dc541mi-phpstan-2.1.32 \
  /nix/store/f8ix8538knlv0gifxsaw47fv3k2nifzv-psalm-6.13.1 \
  /nix/store/ms8vz0xcdj6yyfzj8fg7sx81829b0qaz-box-4.6.6 \
  /nix/store/barfqk75l9hyzz60b63n7fyahwx3jsw3-castor-0.27.0 \
  /nix/store/hlhijwkj4j4bqz3s3qggbkiqz1zkiacb-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/d5mkcx8vdr1vakd2mda902i3601ngc9d-composer-2.9.2 \
  /nix/store/wxyps6v9s7hfpm9ya8axzifik224f825-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/n8yis0498fah3pyvdxvv5l4q369dmw32-grumphp-2.17.0 \
  /nix/store/f92dpj7grbkny062gfc4j0pwnbxz4s0y-phan-5.5.1 \
  /nix/store/cwibskbmafgslcrjz7z8xp53v0shr45d-phing-3.1.0 \
  /nix/store/mla81y6xxs6hz4i79zp2v23kflvz7b09-phive-0.16.0 \
  /nix/store/cb6ql7yfx3hnxyz0hr1rbj9g9p7zbw56-php-codesniffer-4.0.0 \
  /nix/store/ph605z5i7zrgj75mgn0x5dy7x82vgx63-php-cs-fixer-3.87.2 \
  /nix/store/fg0pq3aajqc4zsvwv37s265z4cmmq2hs-php-parallel-lint-1.4.0 \
  /nix/store/0mfq41kgs0538g6f9v2jwghmv1n42xw0-phpinsights-2.12.0 \
  /nix/store/27xv5wlsdd5y9p9sxswc5bdcwlfg153i-phpmd-2.15.0 \
  /nix/store/yd1wfg7142q5jyhh4d6vn6q7gzbd2lz9-phpstan-2.1.32 \
  /nix/store/q1nlvwl61kgwkkm0wxfr50m92xw1nccf-psalm-6.13.1 \
  /nix/store/vkaz5gqq4is1km2dx5pwc9c2c1zflm6k-phpactor-2025.10.17.0 \
  /nix/store/0icwn3db44axyznr8wxsg2nqqnaazgxg-phpdocumentor-3.9.1 \
  /nix/store/q1gp530cyrwhwn8wih0rx7bfypyfakc1-phpunit-12.5.1 \
  /nix/store/hn513wygikjcib8nyh1ni9c63b043sg1-pixelfed-0.12.6 \
  /nix/store/1jj87ahnhs279niiylccm9pacz5r764k-postfixadmin-4.0.1 \
  /nix/store/hw8lr23c9cpx52kf7s3iw2mga2dbq4vl-pretty-php-0.4.94 \
  /nix/store/c4amkxcd181gmdwskmmlzdvw1l5xk6if-psysh-0.12.7 \
  /nix/store/sinm5frkfks2i7n4kwmgl0nnaqs4v23f-roave-backward-compatibility-check-8.15.0 \
  /nix/store/jx4ahs69xc4zynl3ziybbzal3hr0kx4b-robo-5.1.1 \
  /nix/store/kidfdccsw215g2181wgy1w4zlgz75pi0-snipe-it-8.3.6 \
  /nix/store/pnp7x5wpxfjqwgjk22ala7a4j1g8mjsn-vimplugin-phpactor-2025.10.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459254-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v0iacfx8l4pcjwa6w7vp3z1xx1kjz3cp-adminer-5.4.1 \
  /nix/store/yyhdrnm4pdn37nc0vglccfbw3v4cb1ic-agorakit-1.11 \
  /nix/store/9dd7d1rgbh2nxcami1d7bpx0l5rldqz6-baikal-0.10.1 \
  /nix/store/kz1ljr6rlnllxdi746hk64fgw2kfy30w-bookstack-25.11.6 \
  /nix/store/cgfryi2lnfapr8xi6xd994wqw98n7gh2-composer-require-checker-4.19.0 \
  /nix/store/lrr4gzvkv13qxxl0kqx2bj4rqga5fna0-davis-5.2.0 \
  /nix/store/cqixb43axfsgfzr7vgcbjj99fna7f8zq-deployer-7.5.12 \
  /nix/store/vbhi70vl99yr82x6m8wjfgahfqdkv69y-drupal-11.2.7 \
  /nix/store/ayswjp2qxnk7g2r6p0b83n8bpbz6arrz-engelsystem-3.6.0 \
  /nix/store/vlhbjwj0sfhvq20klmvxsivxl376lrk4-firefly-iii-6.4.9 \
  /nix/store/qcanq7l1f90ryih7xa9lc62l2kvjk3h0-firefly-iii-data-importer-1.9.1 \
  /nix/store/pjcwd080yvvyz6wgfj42ppisa7azl9vd-flarum-1.8.1 \
  /nix/store/wcv16rpric2kzaaffw0a4wj6giahh7ks-grocy-4.5.0 \
  /nix/store/j9y60ldy68d8y4x2gkxcvhq6nsamnl9l-kimai-2.44.0 \
  /nix/store/8ssql1i444aiss3ldz3dw25wmbp3ln13-librenms-25.10.0 \
  /nix/store/ycbysmah3f19ny7rx3dmx8q5q4si1bsf-movim-0.32.1 \
  /nix/store/bm8896aqhmfqsldhvf74ddiad53kiiid-n98-magerun2-9.1.0 \
  /nix/store/99miy8i8424q95lc8qwqs66hc88w62a3-paratest-7.13.0 \
  /nix/store/km5slydhq6xw8qsg236ga8wk9hhhcfcw-part-db-1.14.5 \
  /nix/store/n9g0363c409zgqsyliy187ffy1zp1xc5-pdepend-2.16.2 \
  /nix/store/2lvjfwvp0jmj305hgpddbix4jqfxva0d-pest-3.7.4 \
  /nix/store/jdnlinw3mnj9xsss47i3n220ickyk5ck-phel-0.23.1 \
  /nix/store/553dq72xdy3c4r3lzrgzcjxdksi068an-castor-0.27.0 \
  /nix/store/ffzxnp8lwds7g4igp0z3i6qjb6l6jh1v-composer-2.9.2 \
  /nix/store/4pa59zmwmr09nzx60wvzczyrz5z8ffl5-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/7l7d90s3yd3vvq21sxgyzhax4ygiwp6q-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/1rkavhz1qgfy01hlyjqk4bbz38gzch8p-grumphp-2.17.0 \
  /nix/store/f6b534234nhpfw1xdlc5ycj5z1pfaqwj-phan-5.5.1 \
  /nix/store/ng6q6v2nb7ax6ks4p462lsa93ibfws1n-phing-3.1.0 \
  /nix/store/7a4zx7c348rqyazvlisp3n9j37pc2sp5-phive-0.16.0 \
  /nix/store/lxrwfjymxn7djc2v0fiqh802icqabhmf-php-codesniffer-4.0.0 \
  /nix/store/wpmrx0jr5y3gyrqb1x6jpzns0r5fp8yi-php-cs-fixer-3.87.2 \
  /nix/store/yrj0hadi5v5gxbf9j5hvy7gy25l3qv7i-php-parallel-lint-1.4.0 \
  /nix/store/0gy586pyy0hh1h1nlr57vwp9z4bch1r0-phpinsights-2.12.0 \
  /nix/store/fs71g10hd3fk6j8py6hgp9qw454jqvq3-phpmd-2.15.0 \
  /nix/store/9miq12pshagxy7r59h406acsz7d2i3n1-phpstan-2.1.32 \
  /nix/store/yn7y85n4xm7niccp5dc51mlcln7cjmwa-psalm-6.13.1 \
  /nix/store/rhlkimi5ndccbv409dk0h1nh1hw22jvq-castor-0.27.0 \
  /nix/store/85xw39s2igvi00gc9md526vl0yxix272-composer-2.9.2 \
  /nix/store/c98g7fyi66wbs13nl3yic06h1b1pzgrh-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/4ia3dnlqh9r27v26mkdr5hs1s4lk5a2f-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/2iik5ldqkzipfb3cr7zwp72sjkb7vxpb-grumphp-2.17.0 \
  /nix/store/f4j46bfrw700rv2h1q63qy594aj0y0yz-phan-5.5.1 \
  /nix/store/a84lq2699k1nmwll5bpm6v03x5428gg2-phing-3.1.0 \
  /nix/store/kwldvsmabph9hm5qc9cqa98zk5naj9d8-phive-0.16.0 \
  /nix/store/xbdq74cmk5n5w5bbnln3in6k1gg1yv82-php-codesniffer-4.0.0 \
  /nix/store/5ms76qa7qq9r74mn7bdxzzv20m9z1vfw-php-cs-fixer-3.87.2 \
  /nix/store/v560dj5b4jpqhmlac9nkgnplm2zilni4-php-parallel-lint-1.4.0 \
  /nix/store/r7vg838pa2dir9v70njrjrq3kqpc6h8y-phpinsights-2.12.0 \
  /nix/store/cfflq8z7vk81d20wyil0gqy3hnz7023a-phpmd-2.15.0 \
  /nix/store/bn03izjqdp2zcpkjhx49m9bp530klpqy-phpstan-2.1.32 \
  /nix/store/glgmydfwrmbk13i14clkpc41gf27w9i9-psalm-6.13.1 \
  /nix/store/8cz0gihv8cs0i9ywgpbd32d6xyy8z16h-box-4.6.6 \
  /nix/store/2kjpb96205l9p29ifx0gjqdf5lkaf0cy-castor-0.27.0 \
  /nix/store/g3l28524y0adr4d1lby6xqx7sy2nl9bw-composer-2.9.2 \
  /nix/store/rcv2wdamv7xl0gf8y5h4y49q53flp7gf-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/j2s8h39n3skwrl0zim74imb023ry5kjy-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/ng5cisxy7bdn2rfs64ls18z33v2fgbxg-grumphp-2.17.0 \
  /nix/store/hzzrcp4yar4simdx9fmm9dkl3qgc4ms1-phan-5.5.1 \
  /nix/store/n251qf3n4jiasy0r4vbmw4c1s7ckvyhw-phing-3.1.0 \
  /nix/store/y8vxma911bbh0474q10h2fby6nfi9i2f-phive-0.16.0 \
  /nix/store/3p4im01lwj18f8nl095z6vxk5pcsqawq-php-codesniffer-4.0.0 \
  /nix/store/k98qp396rg6phsv96iyyyfsq1vmz9bxg-php-cs-fixer-3.87.2 \
  /nix/store/ilmlxf6yvj6h3zbwm1rc1nzczipbkd9j-php-parallel-lint-1.4.0 \
  /nix/store/9bwm87k1ppjnjcxxfral82hs181vc64g-phpinsights-2.12.0 \
  /nix/store/1gl1rcd4ckxqj5kzi2x3brsb8imgvp9j-phpmd-2.15.0 \
  /nix/store/zs72qdlmpz6m826cfic1xpri1sjnv7py-phpstan-2.1.32 \
  /nix/store/d2ca6d7n589y2clm7q4w5g8v14xwsgk7-psalm-6.13.1 \
  /nix/store/13db5j6lilf8fas3hxn1sj58qg9zgf2g-phpactor-2025.10.17.0 \
  /nix/store/qqp3c286mkyagn0b9i1s1635x2yjilfn-phpdocumentor-3.9.1 \
  /nix/store/1540dwmjx4r2wql0zkwc1la49mqgmxg4-phpunit-12.5.1 \
  /nix/store/ns8af45jha6wgsvyl8ks1qhvb336j0xc-pixelfed-0.12.6 \
  /nix/store/099d497nxs82f67izkyjc7bw7ha7bi0b-postfixadmin-4.0.1 \
  /nix/store/siziwpwh235hksv65f29k69p5i7g0169-pretty-php-0.4.94 \
  /nix/store/crx9nz8raw2w1rvwqhfw6ihmhysrd1kg-psysh-0.12.7 \
  /nix/store/8wy8b5n1ij0vkqxp57zcmdwlx6jw1rkr-roave-backward-compatibility-check-8.15.0 \
  /nix/store/g03mh65jd26s2yjps2ypb38sbsy4l5gf-robo-5.1.1 \
  /nix/store/g3i7mg6c662f4qkh4hsla98k5766blgq-snipe-it-8.3.6 \
  /nix/store/7dcplmiw9zry3lh8153hmvzwlhns83j3-vimplugin-phpactor-2025.10.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459254-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kcgzjgnj3lpnpzg0kzjqf2hpnpj4rwfl-adminer-5.4.1 \
  /nix/store/08czzayr8ghb41nhcaipmpfagchjsaxx-agorakit-1.11 \
  /nix/store/lbxg8cqzfqqmvyfsfkpypcfv4ks1mibp-baikal-0.10.1 \
  /nix/store/a5ipm36jh2y047vmp6jdq6jg3pnkxj9d-bookstack-25.11.6 \
  /nix/store/zzyigq60cax7lr4s74p7aarh6pqyz1b9-composer-require-checker-4.19.0 \
  /nix/store/q98bd3hhvdxxicg0n73vny288va0l2af-davis-5.2.0 \
  /nix/store/n7mlh1sbwf64083qzdbiazcv616qxdca-deployer-7.5.12 \
  /nix/store/0m0lzpn97yiqg15c48mrwgaal57796kk-drupal-11.2.7 \
  /nix/store/fnwvb0qzc7v4aj11j6afsmq0qgqazg2c-engelsystem-3.6.0 \
  /nix/store/2yp9j153m856z6sqszrd3jsbnk777qmk-firefly-iii-data-importer-1.9.1 \
  /nix/store/zvffrc24n2xsk3ikdaf84561qq4n8pfa-flarum-1.8.1 \
  /nix/store/j2l55q25hs5w2ipm1alh4fr5x0g6gyzc-grocy-4.5.0 \
  /nix/store/mc58rq9q11bkfyhgyblrc8hfglb2wr9b-kimai-2.44.0 \
  /nix/store/dr4s45j5vcw9hklm07p1w4k4imbmpyv7-movim-0.32.1 \
  /nix/store/47rq402nim10s7p7ij7l2qlmmiib7n0h-n98-magerun2-9.1.0 \
  /nix/store/ba3f85na1zw5p82h172cpyr3avksylkk-paratest-7.13.0 \
  /nix/store/ydjans17hgl4m117fb0njrbj3avcnwd0-pdepend-2.16.2 \
  /nix/store/za8ybxkb43r8nyiqwpf3brgxhcyfj963-pest-3.7.4 \
  /nix/store/yxmbmjb9ffg0fpdnk43jvpgijslvaibv-phel-0.23.1 \
  /nix/store/dm9i7mwmrdpca2nlzmkfyxf52sdg259c-castor-0.27.0 \
  /nix/store/jicrz6dwq5js5ia5jjsn7cqz8wwkxl7m-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/m765ywcvcway17zsh2as6wfalkxl1l70-composer-2.9.2 \
  /nix/store/rlyk2x3cbizgdc6azgvbai1y82ljsrry-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/xnx26sskyr6hvhphzj97sbls26nllqrd-grumphp-2.17.0 \
  /nix/store/38vym2k8syrwsijcibpybkjzb0fsag2h-phan-5.5.1 \
  /nix/store/hg0s4lrpbg5c9p9y68zi2053a3gpm7hd-phing-3.1.0 \
  /nix/store/z8bbwsi84m857v8v0hxw9dvpn8x2mwym-phive-0.16.0 \
  /nix/store/hqkfkf97bl8wv5l8vd2gml4smgxbab53-php-codesniffer-4.0.0 \
  /nix/store/msri1fi5bsv2fi5mi6dnjba7bw7b7lw6-php-cs-fixer-3.87.2 \
  /nix/store/58n40lmigdxh0bi7iwqdsfqvcm3d5pfi-php-parallel-lint-1.4.0 \
  /nix/store/rc1j4bmsplsqigcwi6pfs26mbdm6ll8y-phpinsights-2.12.0 \
  /nix/store/bfz9s57np0gwz67wx56m7kijdpaka3ch-phpmd-2.15.0 \
  /nix/store/wlc2i7w570x9i5x5k2sc5wjdwbs2d1zs-phpstan-2.1.32 \
  /nix/store/0mc38hhb9i1clsapp0i7xszshj7k3xb0-psalm-6.13.1 \
  /nix/store/rbnl1gjg901hk0znzfi5fpym3wdmr3zc-castor-0.27.0 \
  /nix/store/1ixyiks6ajlss9pprci6ml4diqafyjqa-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/37f43c2miyh1vg6kl1acxqs83hx6sscf-composer-2.9.2 \
  /nix/store/992ryz1y6q394s1s1pnd16d49i841s63-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/6vwsfhi6a61dalk2zblwvy6kgps0nlbm-grumphp-2.17.0 \
  /nix/store/jjf4abbfgyl48r084faq2mr27zckx2xd-phan-5.5.1 \
  /nix/store/vgsfrkyf7xs2zm59dvncimz07zgmdki9-phing-3.1.0 \
  /nix/store/46b8dffd6z52r17a4ngidlbalz3cdw23-phive-0.16.0 \
  /nix/store/154wr9a2fkwvqk0al89r1rxpgxri8cl3-php-codesniffer-4.0.0 \
  /nix/store/k8ykz8djgky05343q5zs2pbmx1iyq7w9-php-cs-fixer-3.87.2 \
  /nix/store/bg5cf2rsd7azp0y632r6grl3clysj6ri-php-parallel-lint-1.4.0 \
  /nix/store/7i93wfbrcv822ppj53hbhd5r7h9cqc8c-phpinsights-2.12.0 \
  /nix/store/5max8yfrk9zfpvrsp8j7x6719hira7pm-phpmd-2.15.0 \
  /nix/store/gppcwnxdy0nws8my8plrqqkdi4xjg5bb-phpstan-2.1.32 \
  /nix/store/wq5jy2sxfz9mhgwkic2jvq25sj2yn8q9-psalm-6.13.1 \
  /nix/store/63cfxa7rdyq0j91dmpc45xm58imbaygp-phpactor-2025.10.17.0 \
  /nix/store/czh4534gb7kf3xgs7b6hxdsxbycszxgj-phpdocumentor-3.9.1 \
  /nix/store/nr8dp4453b2xj8rd6lf7y544ixbq3f0a-box-4.6.6 \
  /nix/store/401lzmc6pkpm09f0fbg532krv2iyn5sr-castor-0.27.0 \
  /nix/store/30g4siawa0aalw8mvhg3rhlp37ifg96d-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/b4q8jvzj8zk9dpp2k22zly99kzh6b0h3-composer-2.9.2 \
  /nix/store/nfbv78wai8152hjiaa5hlhqzz4wldgi3-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/p4c8r6gcpclcxfdgq0iz93jpwcp03931-grumphp-2.17.0 \
  /nix/store/mj9n4ffi3dvp7776rnm8wmp80xy9a9fc-phan-5.5.1 \
  /nix/store/iqhxy9ww2b76cyl62xbwnn454vq9q8xs-phing-3.1.0 \
  /nix/store/1y89f8iv9wqa01hsngmmhrp5nvbvaaj1-phive-0.16.0 \
  /nix/store/14sbrasf78kjfa89n4jca5bsvr0qlfpr-php-codesniffer-4.0.0 \
  /nix/store/ijzdff1yganx55n1yqqir8jgvg4q21nh-php-cs-fixer-3.87.2 \
  /nix/store/cxm03yj8f409l0fxvmgs4c3k8khfhzh5-php-parallel-lint-1.4.0 \
  /nix/store/amy3zir7g54iyiq4hccfkix4ia99hvln-phpinsights-2.12.0 \
  /nix/store/bvjr3airmxh33yypynn2sbx3gr72b681-phpmd-2.15.0 \
  /nix/store/03la5vqmvkybsv9rl8k2nvpyjakigvwv-phpstan-2.1.32 \
  /nix/store/j8fym9da7wz6lfg9dhjp6bvwv749al7s-psalm-6.13.1 \
  /nix/store/srkvc9d7lrfnlj752hk9zlcyzy0g12h4-phpunit-12.5.1 \
  /nix/store/6q4280arrkcy9hhl91hvh67cwlah377z-pixelfed-0.12.6 \
  /nix/store/9ahyvl6v8cjcba4x8cqizzi4mywnk2df-postfixadmin-4.0.1 \
  /nix/store/zym54xsj92d465k2f25hrqa5izrvv5m0-pretty-php-0.4.94 \
  /nix/store/n7zn78fm7vcb4savi54bkc756rxfm53x-psysh-0.12.7 \
  /nix/store/q6i5h1v7f7ybrg593spnj59y0mq3y9sh-roave-backward-compatibility-check-8.15.0 \
  /nix/store/wq7prcjial61knddrys88irl64q7s18w-robo-5.1.1 \
  /nix/store/sblpchkgi8wyx3h8pk71znzf2m0bz1a5-snipe-it-8.3.6 \
  /nix/store/638idyf3f8sm8abqvy4l9pvwl5cp8cw6-vimplugin-phpactor-2025.10.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459254-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kglfy96y8pyl8l2i55yw1x1cpivkyc2p-adminer-5.4.1 \
  /nix/store/m8vwk7bzngl6v2i2ri68fbdr7sd4yryd-agorakit-1.11 \
  /nix/store/yk650xav8l5j7yimp35kbfw1l7y0jr77-baikal-0.10.1 \
  /nix/store/3hjbi5pw0pi730s2427i95vh81xi9bnl-bookstack-25.11.6 \
  /nix/store/c8nifg4nbz3anfmx341kywy8489qvidk-composer-require-checker-4.19.0 \
  /nix/store/i192h84kcdfy6lsrmajsgvvnsi23y7r3-davis-5.2.0 \
  /nix/store/3dbicx6bllzxfyz9iyg611cplv087xy3-deployer-7.5.12 \
  /nix/store/v1cwz3rc7kpmg27655i2g6sg1zfp94pz-drupal-11.2.7 \
  /nix/store/4yrs8y2fr8vrk8bvy23xpj6n2icdzkn5-engelsystem-3.6.0 \
  /nix/store/6hhsv1vs8c591rwwyl0l2a6wlfyhbspp-firefly-iii-data-importer-1.9.1 \
  /nix/store/2dm0cwsz88s7cdyjyr572l3fcnkgcsfv-flarum-1.8.1 \
  /nix/store/pjvw6jpfa46h2qvmvj32p984qrv5gczw-grocy-4.5.0 \
  /nix/store/j9zzsm7yl5ldywqwynrvv6ivzz0zibzk-kimai-2.44.0 \
  /nix/store/2y1r67p8h9b8g9spxvb9rlm8l3w7q08i-movim-0.32.1 \
  /nix/store/qw346ccbssc4xa4g8cn5lfssi8jhdb4z-n98-magerun2-9.1.0 \
  /nix/store/58j02263c9byicclvxxfbrf2j5ggj73g-paratest-7.13.0 \
  /nix/store/76vwwhvnfbi48x7wyaal9rxnw9gay0xl-pdepend-2.16.2 \
  /nix/store/xigwfcwnzwjfq932fhxfyzb5m1mc6jqi-pest-3.7.4 \
  /nix/store/y2c7j70daj0clv1qga2zpw3j31mzlmxc-phel-0.23.1 \
  /nix/store/fjrd7vcw3ifs16bzfkb7r66rwy230a3r-castor-0.27.0 \
  /nix/store/r0xv6fjaldqfkcig9cvhg1kywdpqvhsh-composer-2.9.2 \
  /nix/store/9ikhd6w9yrmfmwvnhad1cfjpsxl11qzd-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/bbx2m87k6w5b338cryj3ypkg8vpc9mrz-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/akhn0cz4y7qsy4nvldra5q0ycq8z1xpw-grumphp-2.17.0 \
  /nix/store/5j1n7ls5vi4lxss1da73xqqgg0ixfdr8-phan-5.5.1 \
  /nix/store/7i9rcbsb1mbjc5fif6n8qlggqp9agb4f-phing-3.1.0 \
  /nix/store/rq8i3fhw3s8agax8czy2n3cdgdqzlib8-phive-0.16.0 \
  /nix/store/qqz381wi1g0a3w3xpbn6izkwdg2gvycn-php-codesniffer-4.0.0 \
  /nix/store/rakskqcjgnjwp44mhklzgc328jwdkrqw-php-cs-fixer-3.87.2 \
  /nix/store/yji7aysw560hn2awbz55kvvymmr2g2cm-php-parallel-lint-1.4.0 \
  /nix/store/yfmmkw5mjbmn1d40yqir72ijx0qbjq49-phpinsights-2.12.0 \
  /nix/store/hpqbcw85p89y29vq2w0z2khqvzkif7dy-phpmd-2.15.0 \
  /nix/store/qfl2hs2v1a7csshg6hjmk3vr8cyvxdjl-phpstan-2.1.32 \
  /nix/store/64blz2ch4bghbscds04v09fzjs0qsqnz-psalm-6.13.1 \
  /nix/store/whqnvcvgzfmbz0mcjpl1zj6x47bv3qp1-castor-0.27.0 \
  /nix/store/04n7whzip535iz6c13q62mamhjfp34pz-composer-2.9.2 \
  /nix/store/qxvg5dc47ilydyj0fp3fq6hhadl4wr33-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/gan8h4zi3gddvvm90cp956d4j7cv4pzw-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/c0mqxzifwvb2j407xj4ydc37daz4p49f-grumphp-2.17.0 \
  /nix/store/5ibjsj7448pig1hmlwcyskdxxdc916ip-phan-5.5.1 \
  /nix/store/ygr3nginyljdy48wkv1fpwyv1i6y5i25-phing-3.1.0 \
  /nix/store/hbd7cpj1wcc5sskaq99idqlh5iq9k0jl-phive-0.16.0 \
  /nix/store/113bfpxxdldwdxkd2rdxwrkaw4qfl8pk-php-codesniffer-4.0.0 \
  /nix/store/d14d4j6j9qp0digs7z4b8bpphk2zw04d-php-cs-fixer-3.87.2 \
  /nix/store/qfs8fv3z9v5pq4i20n6w0h7hj1lyl7w2-php-parallel-lint-1.4.0 \
  /nix/store/snilhza98ha5x9im2lpvawpnw3bjp8mg-phpinsights-2.12.0 \
  /nix/store/mz9g30wgqy3h5ll2v26v3cn97b39pyya-phpmd-2.15.0 \
  /nix/store/djrzs1f6c6n0v2jvrzc3nswlwr6p667z-phpstan-2.1.32 \
  /nix/store/r6if3y992d1l0vs6386nv2qaah8z6qkh-psalm-6.13.1 \
  /nix/store/hj06hapv0h33knrq4gljhsm5lfmfafrp-phpactor-2025.10.17.0 \
  /nix/store/scj34r57k0x86ff27i4w9sihlmw4l9f4-phpdocumentor-3.9.1 \
  /nix/store/0bn8rwxdzi900c15dd09060ws1dia0qc-box-4.6.6 \
  /nix/store/si620hdsxpcczin6mvw4ldj6lwi8f9rg-castor-0.27.0 \
  /nix/store/s1v4j0qcym5kp9rxz4dfr2ixyv7hvbjp-composer-2.9.2 \
  /nix/store/wvkgqhsfgq4gdspw3rhbp8zpg98mlcry-nix-community-composer-local-repo-plugin-1.1.0 \
  /nix/store/y1v74pzjc9qhglpq94sbmp493j5syxfq-cyclonedx-cyclonedx-php-composer-5.2.0 \
  /nix/store/r8xi8zrmika22hccbf9rmslx0nhkkcbs-grumphp-2.17.0 \
  /nix/store/8gw020l4p37hndlaf6j0xr6a4lalyfqk-phan-5.5.1 \
  /nix/store/cmqjb4vq05hys6f1nhpcd6rqgfk744mz-phing-3.1.0 \
  /nix/store/avbb1lvj05vs1lym76c827dw0wj6zawm-phive-0.16.0 \
  /nix/store/vgwr341y3f63mk1q0k0ayn4jfwq9nwiv-php-codesniffer-4.0.0 \
  /nix/store/1492jprl80480dwbmz4zbkkk5n478dmf-php-cs-fixer-3.87.2 \
  /nix/store/8qxc4ch3l631xdgzkr9rrmlp62lrmrdq-php-parallel-lint-1.4.0 \
  /nix/store/c8cbjib27x9a89p61lrzkkxhx2asna3q-phpinsights-2.12.0 \
  /nix/store/nlqb9kqmj1biqskg946sm2r9ni3h3wq4-phpmd-2.15.0 \
  /nix/store/lid9n4143nxsvblq2p69flqp4d3mbhbw-phpstan-2.1.32 \
  /nix/store/8lfnxhs5adq90hg6f1kj5jw0hahr2dkj-psalm-6.13.1 \
  /nix/store/w3x8rd5qmz9n98m5vd0r0zvcgypy40cl-phpunit-12.5.1 \
  /nix/store/7q28s5mra82s60diqa0wizlrvax1cy3j-pixelfed-0.12.6 \
  /nix/store/0f1brkw3mr0fwklvg9nkll6rr5kjlhgx-postfixadmin-4.0.1 \
  /nix/store/7vg8q6x8awmrzqw3sa68cj1yazf0xx4j-pretty-php-0.4.94 \
  /nix/store/abgqniflm1272yxnadxna7k78g7sym3m-psysh-0.12.7 \
  /nix/store/gczg2002581ip8qc0hs83vzsbjnhv2x0-roave-backward-compatibility-check-8.15.0 \
  /nix/store/6dlxnkl64bq556d7pg7m6nfp81s4xjs6-robo-5.1.1 \
  /nix/store/7pr971x3rk9zq2xfl5c4k7lsm7ncpy85-snipe-it-8.3.6 \
  /nix/store/isxn2ms206bmb0lkmarmaqxd3ng776ly-vimplugin-phpactor-2025.10.17.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- laravel

  :white_check_mark: 79 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- grocy
- kimai
- librenms
- movim
- n98-magerun2
- paratest
- part-db
- pdepend
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpstan (php84Packages.phpstan)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---
### `aarch64-linux`

  :x: 1 package failed to build:

- laravel

  :white_check_mark: 79 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii
- firefly-iii-data-importer
- flarum
- grocy
- kimai
- librenms
- movim
- n98-magerun2
- paratest
- part-db
- pdepend
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpstan (php84Packages.phpstan)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- laravel

  :white_check_mark: 76 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- kimai
- movim
- n98-magerun2
- paratest
- pdepend
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpstan (php84Packages.phpstan)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- laravel

  :white_check_mark: 76 packages built:

- adminer
- agorakit
- baikal
- bookstack
- composer-require-checker
- davis
- deployer
- drupal
- engelsystem
- firefly-iii-data-importer
- flarum
- grocy
- kimai
- movim
- n98-magerun2
- paratest
- pdepend
- pest
- phel
- phpPackages.box (php82Packages.box)
- php82Packages.castor
- php82Packages.composer
- php82Packages.composer-local-repo-plugin
- php82Packages.cyclonedx-php-composer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-codesniffer
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpinsights
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php83Packages.castor
- php83Packages.composer
- php83Packages.composer-local-repo-plugin
- php83Packages.cyclonedx-php-composer
- php83Packages.grumphp
- php83Packages.phan
- php83Packages.phing
- php83Packages.phive
- php83Packages.php-codesniffer
- php83Packages.php-cs-fixer
- php83Packages.php-parallel-lint
- php83Packages.phpinsights
- php83Packages.phpmd
- php83Packages.phpstan
- php83Packages.psalm
- phpPackages.castor (php84Packages.castor)
- phpPackages.composer (php84Packages.composer)
- phpPackages.composer-local-repo-plugin (php84Packages.composer-local-repo-plugin)
- phpPackages.cyclonedx-php-composer (php84Packages.cyclonedx-php-composer)
- phpPackages.grumphp (php84Packages.grumphp)
- phpPackages.phan (php84Packages.phan)
- phpPackages.phing (php84Packages.phing)
- phpPackages.phive (php84Packages.phive)
- phpPackages.php-codesniffer (php84Packages.php-codesniffer)
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php84Packages.php-parallel-lint)
- phpPackages.phpinsights (php84Packages.phpinsights)
- phpPackages.phpmd (php84Packages.phpmd)
- phpPackages.phpstan (php84Packages.phpstan)
- phpPackages.psalm (php84Packages.psalm)
- phpactor
- phpdocumentor
- phpunit
- pixelfed
- postfixadmin
- pretty-php
- psysh
- roave-backward-compatibility-check
- robo
- snipe-it
- vimPlugins.phpactor
