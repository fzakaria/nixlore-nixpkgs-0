From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.URIws: remove
Date: Tue, 15 Sep 2026 20:31:16 +0000
Message-ID: <563027.c5687667543@nixpkgs.nixlore.dev>
In-Reply-To: <563027@nixpkgs.nixlore.dev>
References: <563027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563027#issuecomment-5687667543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563027`
Commit: [`c0bdb3c6b17ca970b524a1aec27b8e4520c9430a`](https://github.com/NixOS/nixpkgs/commit/c0bdb3c6b17ca970b524a1aec27b8e4520c9430a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0bdb3c6b17ca970b524a1aec27b8e4520c9430a..pull/563027/head))
Merge: [`afbeceef37ab7328e9c3b5c90abed18af10cfccd`](https://github.com/NixOS/nixpkgs/commit/afbeceef37ab7328e9c3b5c90abed18af10cfccd)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/35018404816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xf8v996rd7wbfkq4ggnm8jxqqjs8g7iw-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35-devdoc \
  /nix/store/walqmy05qg9y2sm1k08rfd59qkr6v1cg-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001-devdoc \
  /nix/store/nllb7zbi7nsncc60mnp0g2467kwim4jj-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000 \
  /nix/store/akl04cg946nngm8qaxf3dd3ffh5yy3d7-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18 \
  /nix/store/7nnw47bnqa9wn4ac1v4413bln8a87lwj-perl5.42.3-Catalyst-Plugin-FormValidator-0.094 \
  /nix/store/c34pzk5fjcgra4cvs6l652wzp60zh6rq-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04 \
  /nix/store/058ggwgy42q4vxki9flar4cx58g9baiz-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18 \
  /nix/store/fck85slj9d5wk1w0d09f33bms5f6lrmn-perl5.42.3-Catalyst-Plugin-Session-0.44 \
  /nix/store/4clm5qyz1p2qmqsaa1dx85h2jbcv306y-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006 \
  /nix/store/zrgd2c44n3p1c5x7w31ji4rqm6za9rxh-perl5.42.3-Catalyst-Runtime-5.90131 \
  /nix/store/pc1nmpqqs5vqsmykxhw1pqz7z3v5vqw9-perl5.42.3-CatalystX-RoleApplicator-0.005-devdoc \
  /nix/store/a9m2znvp2bssy71fingbyhx1qlqh8jz2-perl5.42.3-Catalyst-Plugin-Cache-0.12-devdoc \
  /nix/store/j8b3yzlsnmr3hrwpb9wr7kbglsg1vn93-hydra-0-unstable-2026-03-16 \
  /nix/store/89wcsssrm56y204825rvwkp4jc6asw50-perl5.42.3-Catalyst-Plugin-AccessLog-1.10 \
  /nix/store/0dy76j3gsf6rj3crw2lkfsl17n01sni7-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005 \
  /nix/store/6l7g3r0djz83zgv26191w4j1xqkn3mba-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027 \
  /nix/store/f2zl66k2bkf7g137ymf3jfd6zy20g20m-perl5.42.3-Catalyst-Devel-1.42 \
  /nix/store/94a8bdza7w0q92sk8lf43b1zhs3l6k8r-perl5.42.3-Catalyst-Plugin-StackTrace-0.12 \
  /nix/store/24lzfk8y631g9skyhybqwzlp0d6sy01n-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506 \
  /nix/store/lrj8ff2m3wiji7g0f8ig454lnspssl24-perl5.42.3-Catalyst-View-JSON-0.37 \
  /nix/store/7hvx93c31g16jfdnb35wncxsschf6dbq-perl5.42.3-CatalystX-Component-Traits-0.19 \
  /nix/store/gymisydffza412m01v4gbhchfndrwfar-perl5.42.3-Catalyst-Plugin-StackTrace-0.12-devdoc \
  /nix/store/m18j2j64kfqc8azrffjxlskdaf7bwk77-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000-devdoc \
  /nix/store/qcphr99bqzr619bj9ginv3gs4g1gp91w-perl5.42.3-Catalyst-View-CSV-1.8 \
  /nix/store/803rvbbgcc4vx485cdbbcydirzprsrc9-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16-devdoc \
  /nix/store/hlzq3w59lhzky9c26svm648kqjm180ja-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000 \
  /nix/store/zmnjazgrzj0inmdzpcwjha2d3msl1635-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017 \
  /nix/store/7gzd1fyd7zysgrqzqdf6bazy4bfcn2rg-perl5.42.3-Catalyst-DispatchType-Regex-5.90035 \
  /nix/store/di6fv37dziqpn12dgspjsp1xx6qfr9rb-perl5.42.3-Net-Async-WebSocket-0.14-devdoc \
  /nix/store/wv98vh9rvg9vz5r4m49p3hyshdhf3mbb-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04-devdoc \
  /nix/store/6nsfsq2lg7c4bqhsx05rgspx8a7mlcc8-perl5.42.3-Catalyst-Plugin-Session-0.44-devdoc \
  /nix/store/ar25388dbpi05vd963ljjnsb268y7i1x-perl5.42.3-Task-Catalyst-Tutorial-0.06-devdoc \
  /nix/store/s0jy2cx0kakraipvsvwfg80vcrad1sfx-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16 \
  /nix/store/vy2p7pq47k2s433vc4nbilrb3gzwvipa-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027-devdoc \
  /nix/store/hvincy933g6jkgwlyd4hry0zx4ahv0m7-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18-devdoc \
  /nix/store/c1ml7wlwddm3vpcj1gw3g6yr8xzd5fa4-perl5.42.3-Catalyst-Runtime-5.90131-devdoc \
  /nix/store/9pdzif47yhvn9v17b4g1rkyfyk9mnm9s-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005-devdoc \
  /nix/store/47h0y4hv9fr2xqia4lnhs2mnd52c0qdg-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37 \
  /nix/store/02nhq6wlvzi9lmrnywacd9px26r3q8x9-perl5.42.3-Catalyst-Action-REST-1.21-devdoc \
  /nix/store/y5mq1v03r32y9v2hgf2lwnnvrmsp9cq9-perl5.42.3-Catalyst-Action-REST-1.21 \
  /nix/store/ijwh1zn9bkl4vszlsshrjkmkhfcdymha-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019-devdoc \
  /nix/store/rz53s0df5yzh54gqi8ai9n193w10mhhx-perl5.42.3-Catalyst-Plugin-Cache-0.12 \
  /nix/store/kcx29mqs8fjk7rgkkbfccd1q35y3p8qa-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04 \
  /nix/store/3d8b2vfdfaa74q65js3xaab487q56cfs-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006-devdoc \
  /nix/store/7aw4kfkwgn0wnw8zvm1gd2pnbp0parkz-perl5.42.3-Catalyst-Controller-POD-1.0.0 \
  /nix/store/k543wdni2swi1711w421gqnd8m6y42q4-perl5.42.3-Catalyst-View-Download-0.09-devdoc \
  /nix/store/75ibjx5sjsg5q7r9dqpw7g6gqylmx4rj-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62 \
  /nix/store/2c80rysjp70gm7dm8h4mflfk6bc3sgj1-perl5.42.3-Catalyst-Plugin-SmartURI-0.041-devdoc \
  /nix/store/fclnq1w3ni8ighyh9gxc8x6xpv8ylvrj-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04-devdoc \
  /nix/store/20kv2jpfqq8njmgpzmqzrk8khp5azici-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66 \
  /nix/store/c3wvzzpcyc9gsl06cgkrdad5llk432q4-perl5.42.3-Catalyst-Plugin-SmartURI-0.041 \
  /nix/store/w9nywb1akvy1ir33f679ra8skpv5zkpa-perl5.42.3-Catalyst-Action-RenderView-0.16-devdoc \
  /nix/store/yi22bxd53j1fbahbr2byv0gffdwmfxns-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16-devdoc \
  /nix/store/237hg0rzi8p6fapjnli5wfm1vqzdpsdi-perl5.42.3-Catalyst-Controller-POD-1.0.0-devdoc \
  /nix/store/96pfr2zmd2knz9gyhk81mv4cd92lnrds-perl5.42.3-Catalyst-View-CSV-1.8-devdoc \
  /nix/store/vxam6k1filf9j7hplc4bracwcrw1mfxv-perl5.42.3-Catalyst-Plugin-Captcha-0.04 \
  /nix/store/iy2gv03wa40r1qccwyi67l7xcxp5fph4-perl5.42.3-Catalyst-Plugin-AccessLog-1.10-devdoc \
  /nix/store/fc7dvh0fvr3hf8lic8dlmpczngbbvglz-perl5.42.3-Catalyst-Action-RenderView-0.16 \
  /nix/store/qvf585c98mpq4ws0fqnljqgcfd2r3wm1-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09-devdoc \
  /nix/store/if1017ipv6cqindkbv2dgbfvhhhwcd4f-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001 \
  /nix/store/a9pmnlfy8nk5za76xglxriga4c7x2as3-perl5.42.3-Catalyst-View-Download-0.09 \
  /nix/store/bkm39h927k017vqpp639l92rag3412ka-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15 \
  /nix/store/vyil2hy1l5zjgg4zw782ksdasjbc2d4i-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006 \
  /nix/store/97mhd8ki5iyfli2iiwgfmhbhwx2i13lm-perl5.42.3-CatalystX-Script-Server-Starman-0.03-devdoc \
  /nix/store/l9zps2283k3rmwcnxva8j2i8xdzcmjad-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18-devdoc \
  /nix/store/fl1aazrfk2v9inkmz9lsyp46h0vkw02d-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16 \
  /nix/store/ihwagv3zx2sp2qriqdk3ml7qprqj8x9c-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35 \
  /nix/store/glylmg8h780hzwxlmw9i74hwq71n4szb-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66-devdoc \
  /nix/store/i6baxffc31kb6zy4rp1l27zc2sv166i7-perl5.42.3-CatalystX-Script-Server-Starman-0.03 \
  /nix/store/k3jjwih2acliif30qs06q9vkzwn7f29f-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000-devdoc \
  /nix/store/l1xhb5aayvgs2qqn6a0v6mgkw3xxmhnz-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15-devdoc \
  /nix/store/x05vawp2nnflyfpjmqiwp75bv3xqaqka-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019 \
  /nix/store/q7yj43ds17idz6j3csizxg87bhcahrkc-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017-devdoc \
  /nix/store/kzhch90h0hyxrcf37w0faxk0f0ankzr7-perl5.42.3-Catalyst-Devel-1.42-devdoc \
  /nix/store/45rwrq5ndd6pi5wjg74zk6ssym8in0ny-perl5.42.3-Task-Catalyst-Tutorial-0.06 \
  /nix/store/l39jnjgyccrkz3v2fla41416s4whg26q-perl5.42.3-Catalyst-View-JSON-0.37-devdoc \
  /nix/store/a84ykh4vqi2aw4c3c4gasxngjib6gxjq-hydra-0-unstable-2026-03-16-doc \
  /nix/store/9aiqdslga0wyf30fwhm1pg2dxbayc6cz-perl5.42.3-Catalyst-Plugin-Captcha-0.04-devdoc \
  /nix/store/57jy72wn4gf1mdw47r7h0v8c0jz2xhr4-perl5.42.3-Net-Async-WebSocket-0.14 \
  /nix/store/v4n85wlx16x3vabxz0drz8q6mg65sm5d-perl5.42.3-CatalystX-RoleApplicator-0.005 \
  /nix/store/40jad90pmk7ql8q3svcm8gx45kz3lb2g-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09 \
  /nix/store/qf4acq6wxm9bba6vxxpibdgqmv1xparm-perl5.42.3-Catalyst-View-TT-0.46-devdoc \
  /nix/store/7cs0j0c9pj9npmzgzkky3fcc6fa65zb1-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37-devdoc \
  /nix/store/lvxk2md2k0v935yigpv8mh72hm71r2sc-perl5.42.3-Catalyst-Plugin-FormValidator-0.094-devdoc \
  /nix/store/l3jvllnlv0drpfwqm2x9xdhyv4yr9xf2-perl5.42.3-CatalystX-Component-Traits-0.19-devdoc \
  /nix/store/087961czgq66dd1wnklikxq1djf766n1-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006-devdoc \
  /nix/store/bjnp6b58vcs2rfr6knij28cmpk4sik73-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62-devdoc \
  /nix/store/7ndgi4pyghg3vai2fvf1159wq390afs2-perl5.42.3-Catalyst-DispatchType-Regex-5.90035-devdoc \
  /nix/store/c4ighy5h9bq49gwgkqhapfmidcyxphha-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506-devdoc \
  /nix/store/kbhdcz5isn48wy6h4pdg0hldnvkhgcyw-perl5.42.3-Catalyst-View-TT-0.46
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/qdsxcri1z494fvlcimclxrhmga9rhf9y-perl5.42.3-CatalystX-RoleApplicator-0.005-devdoc \
  /nix/store/2p09b4zdg80f6pzjilwg6xffgmlfyv7a-perl5.42.3-Catalyst-View-Download-0.09-devdoc \
  /nix/store/ydm1jjvafqijkz9flldnd1kd8ijsc8sd-perl5.42.3-Catalyst-Plugin-Session-0.44-devdoc \
  /nix/store/qf25jzfmcszcfk1qjqkjxp9qn1w3crgs-perl5.42.3-Catalyst-View-TT-0.46 \
  /nix/store/3km3i56dqs9qb5ihmkccyvjwgvql4q1x-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005-devdoc \
  /nix/store/6ymwnqqkkm0g26jjk74mc64v80m6c192-perl5.42.3-CatalystX-Component-Traits-0.19-devdoc \
  /nix/store/bznb1mcnsmarr8k880fnmh6i8a322rzx-perl5.42.3-Catalyst-Action-REST-1.21-devdoc \
  /nix/store/lvqp4j5xkp0755ark9wk6zq6zpl491f9-perl5.42.3-Catalyst-Plugin-Cache-0.12-devdoc \
  /nix/store/i0v2x375j07rjlanz6jvx3acczfxgsqz-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62-devdoc \
  /nix/store/vw8kmvzf0hsgk7ks9s2qlx8wkk5qyi16-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000-devdoc \
  /nix/store/6i4fknjrmlclvkfyxcbp9ayc4633rwwc-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04 \
  /nix/store/g8ri9lfvn9mz33c3cvw2nzqlyqn2nbl9-perl5.42.3-Catalyst-DispatchType-Regex-5.90035-devdoc \
  /nix/store/0hjadmqhvdf5p3kvbdsikc6cic0m7ki6-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16 \
  /nix/store/mk659v88bsjk3ahwv3g2g4zq93khpd7j-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18 \
  /nix/store/g5v7lqcsr30k38jarn6p13r90ld45ib5-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000-devdoc \
  /nix/store/1zhcfkwhf7yv5l02icfr52xbkh44g6jk-perl5.42.3-Net-Async-WebSocket-0.14 \
  /nix/store/xjprqlqpm4ikwj2568nprc6l1xq68pxv-perl5.42.3-Catalyst-Controller-POD-1.0.0-devdoc \
  /nix/store/bdg45v28702krfyk8bj7d1jgygrrbai0-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15-devdoc \
  /nix/store/jv2zrdb4d9ma71161lmxi01xl1xr2ykb-perl5.42.3-Catalyst-Action-RenderView-0.16-devdoc \
  /nix/store/nsz5f5aryhjn8liiy3yrk76xl8n0q3vz-perl5.42.3-Catalyst-Plugin-StackTrace-0.12 \
  /nix/store/gr6llhwk8mzk9cavwfc6xbcv111krls7-perl5.42.3-Catalyst-Plugin-Session-0.44 \
  /nix/store/w1j0szml3wg9f6va30isiqyhyjszpc2p-perl5.42.3-Catalyst-Plugin-SmartURI-0.041-devdoc \
  /nix/store/1acwa23zxmzd21dbwhmbj2dv2fcnj8ig-perl5.42.3-Catalyst-Action-REST-1.21 \
  /nix/store/xcxnyxic6y90nr56k4hpb01z886w82sx-perl5.42.3-Catalyst-Plugin-Cache-0.12 \
  /nix/store/zjfilmx22hgd5i229ppk158m3vs53vgh-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18 \
  /nix/store/fwicvhd3iza0viwwmcl0awnbn1jzvbx7-perl5.42.3-Catalyst-Plugin-FormValidator-0.094 \
  /nix/store/4qn0xjppzhrvsk5z179y015mrl68fd1h-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37-devdoc \
  /nix/store/hafp40k5kr9wj6dcxj7jx89jl7rpjxi1-perl5.42.3-Catalyst-View-TT-0.46-devdoc \
  /nix/store/xikbcgcyh2js80r1r88gz4gsbpaxx2k6-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35-devdoc \
  /nix/store/n6gf36j1p9knamsplx2c7gi9rclk8g73-perl5.42.3-Catalyst-Plugin-AccessLog-1.10-devdoc \
  /nix/store/fvbbzb146pxajyj3ic8rfw8jmiaxkkia-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04-devdoc \
  /nix/store/qpf7xv8s43vawk7qjs70x3mgndcljlh2-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09-devdoc \
  /nix/store/02w3s7disjq7wnqp60j1dmjqbpvi2ybd-perl5.42.3-Catalyst-Devel-1.42-devdoc \
  /nix/store/r48jhbjfrzcy1d92gc9j6cjhz515njw9-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09 \
  /nix/store/qaqw388isny7mqk7kvmmj0sx5vc4440l-perl5.42.3-Net-Async-WebSocket-0.14-devdoc \
  /nix/store/v9rf3lixqf77z9rx0lm3wdkci501ycl7-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017 \
  /nix/store/gwy1ad33yya1mwimpn4ih7m17vrddj77-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37 \
  /nix/store/bfcp4w4ngi13fgwlyg3fbmvaw3jv45i5-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16-devdoc \
  /nix/store/zfin41jwrbb6m1dzz6avpbiwhpd3ah0b-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019 \
  /nix/store/i72646m6gvppmppdpr0das05riagdhjj-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62 \
  /nix/store/9s868qss19l9lq4n0g9iq1npkayqh0dr-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006-devdoc \
  /nix/store/qydacfp0dwipdpj25z56lv5yqw3lnhn1-perl5.42.3-Catalyst-Action-RenderView-0.16 \
  /nix/store/a3apvbq7p2wpbbkgc03fl3a519cizjhf-perl5.42.3-Catalyst-Plugin-StackTrace-0.12-devdoc \
  /nix/store/v6li6axm9k7yz0bxmi7xc942zy80qj9q-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019-devdoc \
  /nix/store/07avlh6a0506l5yq3a1qjjj3kz0br0fs-perl5.42.3-Catalyst-Plugin-Captcha-0.04 \
  /nix/store/67w2a1k0iri95jpl72mgrdq6fx636h1n-perl5.42.3-Catalyst-View-CSV-1.8 \
  /nix/store/w960qfk0dk6frfj8kal6pkjjiip7yxbj-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000 \
  /nix/store/vkvlw75r2cpwlga351yzaqdlh3vdvcba-perl5.42.3-Catalyst-View-CSV-1.8-devdoc \
  /nix/store/d5zj5g8ym87if7b368b7vi5vc6f833yk-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16 \
  /nix/store/fsmqq6hdkwcxrx5l2lcnn97ij00aws91-perl5.42.3-Catalyst-Runtime-5.90131-devdoc \
  /nix/store/l2ls5k4cylvaqjxqcdd9ll5q18y4zxpb-perl5.42.3-Catalyst-View-JSON-0.37-devdoc \
  /nix/store/zajl9wc58fyvmbk2r13qxfwib7n1h3i3-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15 \
  /nix/store/zagy6jywsgywb49s3bhb4f0v1qkch9ql-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005 \
  /nix/store/484nvxx54v5xvnf6ywsi7rfm366rr6qq-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66-devdoc \
  /nix/store/nv6pxvdd641lqz535ydgpmcqdv6132dg-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506 \
  /nix/store/1sim6bvv25ai3sv4m5w11y51v7akmgs9-perl5.42.3-Catalyst-Devel-1.42 \
  /nix/store/7ihmgsdkx1kwll8jdk3d7lvj8jghhhi9-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001-devdoc \
  /nix/store/1kj0nqkpqqn29676imb41809563vbwq4-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18-devdoc \
  /nix/store/n2acf7fdl14xi0jn6rqfkihfxq24zlpj-perl5.42.3-Catalyst-View-Download-0.09 \
  /nix/store/pcjiq3bfwjmff1z252bbnqvrgxyg8ws5-perl5.42.3-CatalystX-Script-Server-Starman-0.03 \
  /nix/store/z68lw0npbq6pqbn07r2f1biy42yv8vly-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006 \
  /nix/store/acvsnis5asvbl9rwiz7cp63cvarlq0kk-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027 \
  /nix/store/yqav019s0mmrqyrmfn0w7apnlx8dd227-perl5.42.3-Catalyst-Plugin-AccessLog-1.10 \
  /nix/store/jxkddrnn4yyl06s3dhmqjcj92cmlccqc-perl5.42.3-Catalyst-Plugin-Captcha-0.04-devdoc \
  /nix/store/8yzy28kqx630mcb3g2qdpn9kx2rcbl3p-perl5.42.3-CatalystX-Script-Server-Starman-0.03-devdoc \
  /nix/store/ldj0p76ni60mm7mw6cn5i5c640bbajxv-perl5.42.3-Catalyst-View-JSON-0.37 \
  /nix/store/1ni0nx7rqclgjk3sr7wy2nw7js3q7lrd-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66 \
  /nix/store/wynwrhlp0n2nni4hlv7j7qbavc95kyf3-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027-devdoc \
  /nix/store/rnc1ch2gj3hj0igr1w8m80qda9g8sb92-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000 \
  /nix/store/4613zn7dia9f3krjff7cbvynyc0pwb47-perl5.42.3-Task-Catalyst-Tutorial-0.06-devdoc \
  /nix/store/1r127j2kv7cqrr9hnfm3iqkq2jcv93ai-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18-devdoc \
  /nix/store/angxlg47aad1xsslnra1js5phcybjsqq-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001 \
  /nix/store/zwvghb09rzyzk5lb67pmry4rpwdxxvqv-perl5.42.3-Task-Catalyst-Tutorial-0.06 \
  /nix/store/dkvg7nl4dibm5mqjcjkczvfgca08kq3a-perl5.42.3-Catalyst-DispatchType-Regex-5.90035 \
  /nix/store/m98vpymzflqxc5wnqwriwdcm78836m48-hydra-0-unstable-2026-03-16-doc \
  /nix/store/lwdrra11a971gjkld2cb223i7k7502y5-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04 \
  /nix/store/s8mkbnliagci7sfz4rw2zh70866014bl-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16-devdoc \
  /nix/store/b1dsscwql4ih94mfqh8sfd06xdpbhw74-perl5.42.3-CatalystX-RoleApplicator-0.005 \
  /nix/store/5rdc7dlsaymz2lcrswr9ydhr1gfyjxfd-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35 \
  /nix/store/m1w74qyy0cs9l84vga6vwkmyp93fqss4-hydra-0-unstable-2026-03-16 \
  /nix/store/nbjygjmdkk6z64c1i517131hkmk8b4c0-perl5.42.3-Catalyst-Controller-POD-1.0.0 \
  /nix/store/cwdyb70jdni6wplbbx6q6nkfifhwqffs-perl5.42.3-CatalystX-Component-Traits-0.19 \
  /nix/store/3nq660jsn4s1pri10drg1n7dgpr039ds-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506-devdoc \
  /nix/store/17213k34s0l36iyb724xb13hzixl6vgr-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017-devdoc \
  /nix/store/zh97klrs5yir90l4lqss0292qxzlsg14-perl5.42.3-Catalyst-Runtime-5.90131 \
  /nix/store/4pxgazb7mj5kd05fbrka1x5xrg0ns05a-perl5.42.3-Catalyst-Plugin-SmartURI-0.041 \
  /nix/store/400lvchhv2hxmncwkm72g1wh5svhi8dl-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04-devdoc \
  /nix/store/dr0aszbip62bdn5xpf2fqbr2rkvphpzy-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006-devdoc \
  /nix/store/0blprwx4vayx2al4h1zpvhyvh2sa20s8-perl5.42.3-Catalyst-Plugin-FormValidator-0.094-devdoc \
  /nix/store/2b5g30asc0ph5rbsvcg1bmiqcydg7xys-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/kz76gj6c5p6grwi5jyyb37sk6cxrjc5q-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019 \
  /nix/store/q7v0p0g6flb4m2zvzxx863zqj51d0mlz-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15-devdoc \
  /nix/store/y5dwn4fsbsmy7drqfxa479dh5w7l9avm-perl5.42.3-Catalyst-Plugin-StackTrace-0.12 \
  /nix/store/91f0p2c6gir0rlzhnj6a4i8832msprcz-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027 \
  /nix/store/cma1a9j2xjdrl27pq3ycnp7pz45vmi16-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16 \
  /nix/store/15l5g68fcg2a2pax0czxfmrb7ira8jaw-perl5.42.3-Catalyst-Plugin-Captcha-0.04 \
  /nix/store/h09jnjppvscbv0lg2v76k7ajvy71i67j-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16 \
  /nix/store/kvmwz2vikhalnizlfh800xyg1jp9g7jl-perl5.42.3-Catalyst-Devel-1.42 \
  /nix/store/n5jxnkqs1ld7vzk6c60894c6c9h91xjb-perl5.42.3-Catalyst-Plugin-AccessLog-1.10 \
  /nix/store/5wy6wia8xzcjyvwxsp49ya7157rwjgk4-perl5.42.3-Catalyst-View-TT-0.46 \
  /nix/store/iiq7xcqzlyj8v51n9hp9fzs2pic3dvvi-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506 \
  /nix/store/gmasnqsbj5d8vyhlzfkmx61jlwqdfpsw-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37 \
  /nix/store/1mchsnmi973kxzkcmap0avw97iq0ccmw-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66 \
  /nix/store/crkz0kaqxcdgsbbn03nkqcgpa47g1vvd-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005 \
  /nix/store/y45kkpmdm7f73kxcz5y6hlad7aisr0fs-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18-devdoc \
  /nix/store/d5xsz9mhghhjg04hnhsvnj5hmdgv1sha-perl5.42.3-Catalyst-Plugin-SmartURI-0.041 \
  /nix/store/pgf1gp3fqyiy18vppc6yghfv2ss6mn5l-perl5.42.3-Catalyst-Plugin-FormValidator-0.094 \
  /nix/store/lsln8drg53lq3k37mqkw5ih1vgwrw38n-perl5.42.3-Catalyst-Plugin-Cache-0.12-devdoc \
  /nix/store/5rqskbr372qva05xs50aii4ijsz8m62i-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04 \
  /nix/store/0shvqlvnyqkilag275yd8kky3r0zkaw8-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18-devdoc \
  /nix/store/z9aakgshsawfziq3nb1j7jzib0901z4v-perl5.42.3-Catalyst-Plugin-Session-0.44 \
  /nix/store/wnq52l570401svixv8yk5f3yq3m80da4-perl5.42.3-Catalyst-Plugin-Session-State-Cookie-0.18 \
  /nix/store/c7fi68wnyxpng2azm2cpchvflkpqyl3a-perl5.42.3-Catalyst-Model-DBIC-Schema-0.66-devdoc \
  /nix/store/27y1ksvh0pjzjr77rgy45gaslzl2xw2j-perl5.42.3-Catalyst-View-JSON-0.37 \
  /nix/store/k5zhr88l18s95h02miggl7jz6vlv00l1-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62-devdoc \
  /nix/store/7668il90kfqyqpmi8mya2wpqj0zw5mf1-perl5.42.3-Catalyst-View-TT-0.46-devdoc \
  /nix/store/53lsj3xycjpdy1k63nljw8dqq1i1qf4q-perl5.42.3-Catalyst-View-Download-0.09 \
  /nix/store/kd4scz7zijawhl1ji18z7slnlxaji8r4-perl5.42.3-Catalyst-Plugin-Session-Store-FastMmap-0.16-devdoc \
  /nix/store/9ifygv3zlr91hncc2mvi7papzyyzjpl1-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006-devdoc \
  /nix/store/i3bpi8kmfgbl1jqz340xqchsrwm749ib-perl5.42.3-Catalyst-Action-RenderView-0.16 \
  /nix/store/8jhddm0kvl08f76yvhsk3rmrhbdhk60q-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35-devdoc \
  /nix/store/l3vxqzwlzl4fdfv5s4f8s38g4g7rcfmw-perl5.42.3-Catalyst-Plugin-Static-Simple-0.37-devdoc \
  /nix/store/1yxjxsvz5dcldbil6waplw7wphgpad3a-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04 \
  /nix/store/9m2mpmykn070w69ns4b5kkzjs49rmk4b-perl5.42.3-Catalyst-DispatchType-Regex-5.90035-devdoc \
  /nix/store/2hd2s111s4grf60rkpclbi0a89k21rax-perl5.42.3-Catalyst-Controller-POD-1.0.0 \
  /nix/store/lwcxxngsqwx73qmkmalqvaayygj8c1v5-perl5.42.3-Catalyst-Action-REST-1.21-devdoc \
  /nix/store/b708bzidk6nsa8p7lhkvw95yfgwyr4ma-perl5.42.3-CatalystX-Script-Server-Starman-0.03 \
  /nix/store/ic37gf6rk5m7v2y8amhdlzqpvrv45qw9-perl5.42.3-Catalyst-Plugin-Session-Store-File-0.18 \
  /nix/store/5s4gzim33xf7n24jqfmci1gvapay98g7-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09-devdoc \
  /nix/store/r4c61nz7kbzdvdc3pji08hrqc1w5k9qk-perl5.42.3-Catalyst-View-JSON-0.37-devdoc \
  /nix/store/jf36svrpn25dvqwgh2fr15jxf1qadh4b-perl5.42.3-Catalyst-Plugin-FormValidator-0.094-devdoc \
  /nix/store/sqsz871l9q0lix49fi9b7fniac0bzyb2-perl5.42.3-Catalyst-Controller-HTML-FormFu-2.04-devdoc \
  /nix/store/8p74jfxqky70a2vip37w4p5am5p752h3-perl5.42.3-Task-Catalyst-Tutorial-0.06-devdoc \
  /nix/store/921sjjfsr5vcx945wvw8n20js4nhdxdv-perl5.42.3-Catalyst-Plugin-Authorization-Roles-0.09 \
  /nix/store/hskc6jswglvdrdfnpl0l9ma8qadja8a7-perl5.42.3-Catalyst-Plugin-StackTrace-0.12-devdoc \
  /nix/store/fl4mn148xbd0pvhjs80cs025jszs6gbn-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000-devdoc \
  /nix/store/rpsk99xkv7ybn7w799jj70dr17cfync4-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006 \
  /nix/store/10a5l15wmln6gw0ycpk7ynaz0z38b79s-perl5.42.3-CatalystX-RoleApplicator-0.005 \
  /nix/store/k7713dm0p151j10arg0daw41r3my7gnr-perl5.42.3-Catalyst-Plugin-ConfigLoader-0.35 \
  /nix/store/0dw1i9b11xwxlx9qnnggnm9nw2jaj4ln-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001 \
  /nix/store/m43g0z7s9zl4llqgm6ig3r74lddsk059-perl5.42.3-Catalyst-TraitFor-Request-ProxyBase-0.000005-devdoc \
  /nix/store/0lgbmq8v3987kbgbwfylw938k1kfjkvq-perl5.42.3-Net-Async-WebSocket-0.14 \
  /nix/store/dxgbjpng1f58ra2xkjji1x2qn9dfjdh3-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017-devdoc \
  /nix/store/pdw5c7zly1m9m4q8x90h63m6adzm1jiv-perl5.42.3-Catalyst-Plugin-Session-DynamicExpiry-0.04-devdoc \
  /nix/store/d2calihbqwb6zmvvmfd3iabf8ff6ampc-perl5.42.3-Catalyst-Authentication-Store-DBIx-Class-0.1506-devdoc \
  /nix/store/zajahjw7gqapmr0xx8fwcgb6x1g1i68i-perl5.42.3-Net-Async-WebSocket-0.14-devdoc \
  /nix/store/1zl770vpp3l1n9kymhziybsr06x7pima-perl5.42.3-Catalyst-Action-RenderView-0.16-devdoc \
  /nix/store/8xvv8g31x13dhcaldncdiry34q2n322g-perl5.42.3-Test-WWW-Mechanize-Catalyst-0.62 \
  /nix/store/49cxh182r7a6qxm5356sbj8406qvxv1y-perl5.42.3-Catalyst-View-Download-0.09-devdoc \
  /nix/store/42lbacpr2k3xaxg9866jp3908hsr1k8a-perl5.42.3-Catalyst-Authentication-Store-LDAP-1.017 \
  /nix/store/advb8qzb6wl3l2360din88s6c53gkzaf-perl5.42.3-Catalyst-Runtime-5.90131 \
  /nix/store/jabb35igikxna3i908mmbbrjb2kq0qjr-perl5.42.3-Task-Catalyst-Tutorial-0.06 \
  /nix/store/sw1d2sjvzwsp6pimr17glv4ppkhb2ijc-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000 \
  /nix/store/h6wy0ljkdabv3npnmd8m15ni9z3wj2zi-perl5.42.3-Catalyst-Plugin-Captcha-0.04-devdoc \
  /nix/store/76sy0p8bvvrjv9x7n26m5444j336wlx3-perl5.42.3-Catalyst-View-CSV-1.8 \
  /nix/store/psk68x1hwlg6imw7a1hgw3x95in70ssb-perl5.42.3-Catalyst-View-CSV-1.8-devdoc \
  /nix/store/6q2myhkafnmghwhphz00sj4in752lx80-perl5.42.3-Catalyst-Plugin-Authentication-0.10_027-devdoc \
  /nix/store/3gg7fnb9n9xzlynflycqaq9355jv14mr-perl5.42.3-Catalyst-Plugin-PrometheusTiny-0.006 \
  /nix/store/lqy0vlkg8818cdzd2aih987bd0vzi6r1-perl5.42.3-Catalyst-Devel-1.42-devdoc \
  /nix/store/jdpx4qmxj2q63b8mgfbnhcfjda492zql-perl5.42.3-CatalystX-RoleApplicator-0.005-devdoc \
  /nix/store/k6g0pkhhbnbyhjyl63lang74zkrafiaq-perl5.42.3-Catalyst-Plugin-Cache-0.12 \
  /nix/store/v57wlbs0pb9vfs34f4phqpqbz5ydxj8m-perl5.42.3-Catalyst-Action-REST-1.21 \
  /nix/store/dpz8nxkcrc2f9bdr0yp5d9l6nm27ai22-perl5.42.3-CatalystX-Component-Traits-0.19 \
  /nix/store/yb8pjx2j6nwad2p5mqlw9xvmymrqsg60-perl5.42.3-Catalyst-Plugin-Cache-HTTP-0.001000 \
  /nix/store/cbvvqyfxiiwx9hlww18sfdylkas1hl5i-perl5.42.3-Catalyst-Plugin-StatusMessage-1.002000-devdoc \
  /nix/store/fyqjs3cjbgf32j7x9apbq1zhqxsszrx4-perl5.42.3-Catalyst-Component-InstancePerContext-0.001001-devdoc \
  /nix/store/2qhidgh71ldfgvv9hs38d6dknc7m3hf1-perl5.42.3-Catalyst-Runtime-5.90131-devdoc \
  /nix/store/y4f6qa7vlfaw1pz9a4kc9v8nbl7g3mdh-perl5.42.3-Catalyst-Plugin-FormValidator-Simple-0.15 \
  /nix/store/y87mphvsrc60n537kh08m5f1wp6284gj-perl5.42.3-Catalyst-Authentication-Credential-HTTP-1.019-devdoc \
  /nix/store/k4l3j4f4xncr2ljdrg6c02zgw7m5976n-perl5.42.3-Catalyst-Plugin-SmartURI-0.041-devdoc \
  /nix/store/89jjflmc22pw0w48ksq9x607j1w1mffr-perl5.42.3-CatalystX-Component-Traits-0.19-devdoc \
  /nix/store/arl94hp94zx0djjz7b36zxad43iyglml-perl5.42.3-CatalystX-Script-Server-Starman-0.03-devdoc \
  /nix/store/z5irvwh36y5rllf32hbiaqzi0a57k7l0-perl5.42.3-Catalyst-Controller-POD-1.0.0-devdoc \
  /nix/store/4iy3l9hkafb7rarhi576iwcbs82201mm-perl5.42.3-Catalyst-Plugin-Authorization-ACL-0.16-devdoc \
  /nix/store/bs57a1xf7lfyacrxk1xlb2hqa86whywk-perl5.42.3-Catalyst-Plugin-Session-0.44-devdoc \
  /nix/store/357jhqwsjnk46k75x1pv460gyd89zq8r-perl5.42.3-Catalyst-Authentication-Store-Htpasswd-1.006-devdoc \
  /nix/store/wgnif3nra2jabjx4y9qi3miz0z6k0lk7-perl5.42.3-Catalyst-DispatchType-Regex-5.90035 \
  /nix/store/hv32v1lyc13s73c7q7brp1lvzsvh8i6w-perl5.42.3-Catalyst-Plugin-AccessLog-1.10-devdoc
```
---
### `x86_64-linux`
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- perl5Packages.URIws
- perlPackages.URIws
:white_check_mark: 45 packages built:

- perlPackages.CatalystActionREST (perl5Packages.CatalystActionREST)
- perlPackages.CatalystActionRenderView (perl5Packages.CatalystActionRenderView)
- perlPackages.CatalystAuthenticationCredentialHTTP (perl5Packages.CatalystAuthenticationCredentialHTTP)
- perlPackages.CatalystAuthenticationStoreHtpasswd (perl5Packages.CatalystAuthenticationStoreHtpasswd)
- perlPackages.CatalystAuthenticationStoreLDAP (perl5Packages.CatalystAuthenticationStoreLDAP)
- perlPackages.CatalystComponentInstancePerContext (perl5Packages.CatalystComponentInstancePerContext)
- perlPackages.CatalystAuthenticationStoreDBIxClass (perl5Packages.CatalystAuthenticationStoreDBIxClass)
- perlPackages.CatalystControllerPOD (perl5Packages.CatalystControllerPOD)
- perlPackages.CatalystDevel (perl5Packages.CatalystDevel)
- perlPackages.CatalystDispatchTypeRegex (perl5Packages.CatalystDispatchTypeRegex)
- perlPackages.CatalystModelDBICSchema (perl5Packages.CatalystModelDBICSchema)
- perlPackages.CatalystPluginAccessLog (perl5Packages.CatalystPluginAccessLog)
- perlPackages.CatalystPluginAuthentication (perl5Packages.CatalystPluginAuthentication)
- perlPackages.CatalystPluginAuthorizationACL (perl5Packages.CatalystPluginAuthorizationACL)
- perlPackages.CatalystPluginAuthorizationRoles (perl5Packages.CatalystPluginAuthorizationRoles)
- perlPackages.CatalystPluginCache (perl5Packages.CatalystPluginCache)
- perlPackages.CatalystPluginCacheHTTP (perl5Packages.CatalystPluginCacheHTTP)
- perlPackages.CatalystControllerHTMLFormFu (perl5Packages.CatalystControllerHTMLFormFu)
- perlPackages.CatalystPluginConfigLoader (perl5Packages.CatalystPluginConfigLoader)
- perlPackages.CatalystPluginFormValidator (perl5Packages.CatalystPluginFormValidator)
- perlPackages.CatalystPluginFormValidatorSimple (perl5Packages.CatalystPluginFormValidatorSimple)
- perlPackages.CatalystPluginPrometheusTiny (perl5Packages.CatalystPluginPrometheusTiny)
- perlPackages.CatalystPluginSession (perl5Packages.CatalystPluginSession)
- perlPackages.CatalystPluginSessionDynamicExpiry (perl5Packages.CatalystPluginSessionDynamicExpiry)
- perlPackages.CatalystPluginSessionStateCookie (perl5Packages.CatalystPluginSessionStateCookie)
- perlPackages.CatalystPluginSessionStoreFastMmap (perl5Packages.CatalystPluginSessionStoreFastMmap)
- perlPackages.CatalystPluginSessionStoreFile (perl5Packages.CatalystPluginSessionStoreFile)
- perlPackages.CatalystPluginSmartURI (perl5Packages.CatalystPluginSmartURI)
- perlPackages.CatalystPluginStackTrace (perl5Packages.CatalystPluginStackTrace)
- perlPackages.CatalystPluginStaticSimple (perl5Packages.CatalystPluginStaticSimple)
- perlPackages.CatalystPluginStatusMessage (perl5Packages.CatalystPluginStatusMessage)
- perlPackages.CatalystRuntime (perl5Packages.CatalystRuntime)
- perlPackages.CatalystTraitForRequestProxyBase (perl5Packages.CatalystTraitForRequestProxyBase)
- perlPackages.CatalystViewCSV (perl5Packages.CatalystViewCSV)
- perlPackages.CatalystViewDownload (perl5Packages.CatalystViewDownload)
- perlPackages.CatalystViewJSON (perl5Packages.CatalystViewJSON)
- perlPackages.CatalystViewTT (perl5Packages.CatalystViewTT)
- perlPackages.CatalystXComponentTraits (perl5Packages.CatalystXComponentTraits)
- perlPackages.CatalystXRoleApplicator (perl5Packages.CatalystXRoleApplicator)
- perlPackages.CatalystXScriptServerStarman (perl5Packages.CatalystXScriptServerStarman)
- perlPackages.NetAsyncWebSocket (perl5Packages.NetAsyncWebSocket)
- perlPackages.TaskCatalystTutorial (perl5Packages.TaskCatalystTutorial)
- perlPackages.TestWWWMechanizeCatalyst (perl5Packages.TestWWWMechanizeCatalyst)
- perlPackages.CatalystPluginCaptcha (perl5Packages.CatalystPluginCaptcha)
- hydra

---
### `aarch64-linux`
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- perl5Packages.URIws
- perlPackages.URIws
:white_check_mark: 45 packages built:

- perlPackages.CatalystActionREST (perl5Packages.CatalystActionREST)
- perlPackages.CatalystAuthenticationCredentialHTTP (perl5Packages.CatalystAuthenticationCredentialHTTP)
- perlPackages.CatalystActionRenderView (perl5Packages.CatalystActionRenderView)
- perlPackages.CatalystAuthenticationStoreDBIxClass (perl5Packages.CatalystAuthenticationStoreDBIxClass)
- perlPackages.CatalystAuthenticationStoreLDAP (perl5Packages.CatalystAuthenticationStoreLDAP)
- perlPackages.CatalystComponentInstancePerContext (perl5Packages.CatalystComponentInstancePerContext)
- perlPackages.CatalystAuthenticationStoreHtpasswd (perl5Packages.CatalystAuthenticationStoreHtpasswd)
- perlPackages.CatalystControllerPOD (perl5Packages.CatalystControllerPOD)
- perlPackages.CatalystDevel (perl5Packages.CatalystDevel)
- perlPackages.CatalystDispatchTypeRegex (perl5Packages.CatalystDispatchTypeRegex)
- perlPackages.CatalystModelDBICSchema (perl5Packages.CatalystModelDBICSchema)
- perlPackages.CatalystPluginAccessLog (perl5Packages.CatalystPluginAccessLog)
- perlPackages.CatalystPluginAuthentication (perl5Packages.CatalystPluginAuthentication)
- perlPackages.CatalystPluginAuthorizationACL (perl5Packages.CatalystPluginAuthorizationACL)
- perlPackages.CatalystPluginAuthorizationRoles (perl5Packages.CatalystPluginAuthorizationRoles)
- perlPackages.CatalystPluginCache (perl5Packages.CatalystPluginCache)
- perlPackages.CatalystPluginCacheHTTP (perl5Packages.CatalystPluginCacheHTTP)
- perlPackages.CatalystControllerHTMLFormFu (perl5Packages.CatalystControllerHTMLFormFu)
- perlPackages.CatalystPluginConfigLoader (perl5Packages.CatalystPluginConfigLoader)
- perlPackages.CatalystPluginFormValidator (perl5Packages.CatalystPluginFormValidator)
- perlPackages.CatalystPluginFormValidatorSimple (perl5Packages.CatalystPluginFormValidatorSimple)
- perlPackages.CatalystPluginPrometheusTiny (perl5Packages.CatalystPluginPrometheusTiny)
- perlPackages.CatalystPluginSession (perl5Packages.CatalystPluginSession)
- perlPackages.CatalystPluginSessionDynamicExpiry (perl5Packages.CatalystPluginSessionDynamicExpiry)
- perlPackages.CatalystPluginSessionStateCookie (perl5Packages.CatalystPluginSessionStateCookie)
- perlPackages.CatalystPluginSessionStoreFastMmap (perl5Packages.CatalystPluginSessionStoreFastMmap)
- perlPackages.CatalystPluginSessionStoreFile (perl5Packages.CatalystPluginSessionStoreFile)
- perlPackages.CatalystPluginSmartURI (perl5Packages.CatalystPluginSmartURI)
- perlPackages.CatalystPluginStackTrace (perl5Packages.CatalystPluginStackTrace)
- perlPackages.CatalystPluginStaticSimple (perl5Packages.CatalystPluginStaticSimple)
- perlPackages.CatalystPluginStatusMessage (perl5Packages.CatalystPluginStatusMessage)
- perlPackages.CatalystRuntime (perl5Packages.CatalystRuntime)
- perlPackages.CatalystTraitForRequestProxyBase (perl5Packages.CatalystTraitForRequestProxyBase)
- perlPackages.CatalystViewCSV (perl5Packages.CatalystViewCSV)
- perlPackages.CatalystViewDownload (perl5Packages.CatalystViewDownload)
- perlPackages.CatalystViewJSON (perl5Packages.CatalystViewJSON)
- perlPackages.CatalystViewTT (perl5Packages.CatalystViewTT)
- perlPackages.CatalystXComponentTraits (perl5Packages.CatalystXComponentTraits)
- perlPackages.CatalystXRoleApplicator (perl5Packages.CatalystXRoleApplicator)
- perlPackages.CatalystXScriptServerStarman (perl5Packages.CatalystXScriptServerStarman)
- perlPackages.NetAsyncWebSocket (perl5Packages.NetAsyncWebSocket)
- perlPackages.TaskCatalystTutorial (perl5Packages.TaskCatalystTutorial)
- perlPackages.TestWWWMechanizeCatalyst (perl5Packages.TestWWWMechanizeCatalyst)
- perlPackages.CatalystPluginCaptcha (perl5Packages.CatalystPluginCaptcha)
- hydra

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- perl5Packages.URIws
- perlPackages.URIws
:white_check_mark: 44 packages built:

- perlPackages.CatalystActionREST (perl5Packages.CatalystActionREST)
- perlPackages.CatalystActionRenderView (perl5Packages.CatalystActionRenderView)
- perlPackages.CatalystAuthenticationCredentialHTTP (perl5Packages.CatalystAuthenticationCredentialHTTP)
- perlPackages.CatalystAuthenticationStoreDBIxClass (perl5Packages.CatalystAuthenticationStoreDBIxClass)
- perlPackages.CatalystAuthenticationStoreHtpasswd (perl5Packages.CatalystAuthenticationStoreHtpasswd)
- perlPackages.CatalystAuthenticationStoreLDAP (perl5Packages.CatalystAuthenticationStoreLDAP)
- perlPackages.CatalystComponentInstancePerContext (perl5Packages.CatalystComponentInstancePerContext)
- perlPackages.CatalystControllerHTMLFormFu (perl5Packages.CatalystControllerHTMLFormFu)
- perlPackages.CatalystControllerPOD (perl5Packages.CatalystControllerPOD)
- perlPackages.CatalystDevel (perl5Packages.CatalystDevel)
- perlPackages.CatalystDispatchTypeRegex (perl5Packages.CatalystDispatchTypeRegex)
- perlPackages.CatalystModelDBICSchema (perl5Packages.CatalystModelDBICSchema)
- perlPackages.CatalystPluginAccessLog (perl5Packages.CatalystPluginAccessLog)
- perlPackages.CatalystPluginAuthentication (perl5Packages.CatalystPluginAuthentication)
- perlPackages.CatalystPluginAuthorizationACL (perl5Packages.CatalystPluginAuthorizationACL)
- perlPackages.CatalystPluginAuthorizationRoles (perl5Packages.CatalystPluginAuthorizationRoles)
- perlPackages.CatalystPluginCache (perl5Packages.CatalystPluginCache)
- perlPackages.CatalystPluginCacheHTTP (perl5Packages.CatalystPluginCacheHTTP)
- perlPackages.CatalystPluginCaptcha (perl5Packages.CatalystPluginCaptcha)
- perlPackages.CatalystPluginConfigLoader (perl5Packages.CatalystPluginConfigLoader)
- perlPackages.CatalystPluginFormValidator (perl5Packages.CatalystPluginFormValidator)
- perlPackages.CatalystPluginFormValidatorSimple (perl5Packages.CatalystPluginFormValidatorSimple)
- perlPackages.CatalystPluginPrometheusTiny (perl5Packages.CatalystPluginPrometheusTiny)
- perlPackages.CatalystPluginSession (perl5Packages.CatalystPluginSession)
- perlPackages.CatalystPluginSessionDynamicExpiry (perl5Packages.CatalystPluginSessionDynamicExpiry)
- perlPackages.CatalystPluginSessionStateCookie (perl5Packages.CatalystPluginSessionStateCookie)
- perlPackages.CatalystPluginSessionStoreFastMmap (perl5Packages.CatalystPluginSessionStoreFastMmap)
- perlPackages.CatalystPluginSessionStoreFile (perl5Packages.CatalystPluginSessionStoreFile)
- perlPackages.CatalystPluginSmartURI (perl5Packages.CatalystPluginSmartURI)
- perlPackages.CatalystPluginStackTrace (perl5Packages.CatalystPluginStackTrace)
- perlPackages.CatalystPluginStaticSimple (perl5Packages.CatalystPluginStaticSimple)
- perlPackages.CatalystPluginStatusMessage (perl5Packages.CatalystPluginStatusMessage)
- perlPackages.CatalystRuntime (perl5Packages.CatalystRuntime)
- perlPackages.CatalystTraitForRequestProxyBase (perl5Packages.CatalystTraitForRequestProxyBase)
- perlPackages.CatalystViewCSV (perl5Packages.CatalystViewCSV)
- perlPackages.CatalystViewDownload (perl5Packages.CatalystViewDownload)
- perlPackages.CatalystViewJSON (perl5Packages.CatalystViewJSON)
- perlPackages.CatalystViewTT (perl5Packages.CatalystViewTT)
- perlPackages.CatalystXComponentTraits (perl5Packages.CatalystXComponentTraits)
- perlPackages.CatalystXRoleApplicator (perl5Packages.CatalystXRoleApplicator)
- perlPackages.CatalystXScriptServerStarman (perl5Packages.CatalystXScriptServerStarman)
- perlPackages.NetAsyncWebSocket (perl5Packages.NetAsyncWebSocket)
- perlPackages.TaskCatalystTutorial (perl5Packages.TaskCatalystTutorial)
- perlPackages.TestWWWMechanizeCatalyst (perl5Packages.TestWWWMechanizeCatalyst)
