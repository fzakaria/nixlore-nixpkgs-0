From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: 65.20.0 -> 65.21.1
Date: Tue, 03 Nov 2026 12:54:47 +0000
Message-ID: <581153.c6604327915@nixpkgs.nixlore.dev>
In-Reply-To: <581153@nixpkgs.nixlore.dev>
References: <581153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581153#issuecomment-6604327915
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581153`
Commit: [`5e56714bc7754442b2422194824e4e909ba15970`](https://github.com/NixOS/nixpkgs/commit/5e56714bc7754442b2422194824e4e909ba15970) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e56714bc7754442b2422194824e4e909ba15970..pull/581153/head))
Merge: [`a4c2682488f454977e5d2d64b2aa825f9ef8543b`](https://github.com/NixOS/nixpkgs/commit/a4c2682488f454977e5d2d64b2aa825f9ef8543b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41623311465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ng9y4dw82xlmzkcjcbgyngv40j0d2dd4-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/hgaankyfjjrv09cdxwn5my9qpiwycm84-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/7c3m49py03qhqxq8sfs0nd4nc9hdsydb-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/27cla50w0yl018yy0cydjixkzx5i41ds-python3.14-netbox-documents-0.8.5 \
  /nix/store/xalslgacp2qg7lrjsamr48p9yhfd0hsd-lasuite-docs-5.7.0-dist \
  /nix/store/spl2qdb2xn51iv1nr847ji0nqqxcm6gd-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/gz1vpxjj50ng85y6v5x5ik0z8aavn1dd-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/ir40dqrsy3l15pplsqpwfwb09b6hfpl9-weblate-2026.9.1 \
  /nix/store/s85gcxhp08nyv36rdwg440q0lfwc2980-pretalx-2026.2.1-dist \
  /nix/store/91yic4inlcszgw2dilfv344c5d36m5ss-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/qyrs051xa8wsbp30d2wpjmxx9mzkaj0j-python3.14-postorius-1.3.13 \
  /nix/store/ih7v04y4cyb61gnjwa8ymc1qfkvqfazb-python3.14-netbox-routing-0.5.1 \
  /nix/store/f2fpl0jh1snf4dvrajcqaxqi8z73lbwd-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/r81w3ldkgr16nj50v73mr10377mqh67f-python3.14-django-allauth-65.21.1 \
  /nix/store/9066csn24smxlqlq4llq5ayvqmrbhfls-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/5imhmkmh2zpra58yp7j5v33manzm83b6-pretalx-2026.2.1-static \
  /nix/store/04sn59hwzmwq7hanbnb3sq5ns51nyqrp-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/9w161vlha17v9nm70dwshdv7v6vydfw0-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/ghbvf34pmy8rb2b8mx874y2zsl2g0yfx-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/dx7ffqcl6s1mvvg2qfh0s13sii7hqq88-python3.14-mailman_web-0.0.9-dist \
  /nix/store/qyj49zbgihi15bwn0sd3swprqp348p6i-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/3wp4wib4s1fkggffc8fnx26hzcjgg6iy-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/z25b5a92ai90abfbry30cd9ww0b34bf4-python3.14-mailman_web-0.0.9 \
  /nix/store/006pcnlm0vfiipm0gvqfb54gcpvka3kg-python3.14-netbox-inventory-2.7.1 \
  /nix/store/qmjx1vr8h68vrq605hg99p0d7v3r0z9v-python3.14-netbox-security-1.6.9-dist \
  /nix/store/gq9im7xmwf3cizazwwjwb8amk4aiy65p-paperless-ngx-3.3.4-dist \
  /nix/store/8yy87cni9m23m0hpd12cckxqxpc55sqq-lasuite-drive-0.19.0-dist \
  /nix/store/zy1jm9xfnzsngln5xrqn25b3nwi09lcc-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/9syk8divf0nqf5mnccqq9j37kf1gzdir-python3.14-netbox-wdm-0.3.0 \
  /nix/store/w38ym65fsq1r6ycbdpl8q1r72lm5c9dx-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/z1gn5ja4rmvppcwwb3f51vdj3alkr1jp-python3.13-django-structlog-10.1.0 \
  /nix/store/mb832yavhrdr6qzirk58x6kvfs21cc6h-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/jvzil9qk1v20clyaqzl28hk5819qwbbh-python3.14-netbox-bgp-0.20.2 \
  /nix/store/4jfh2pvs77blli6d1h0mc4vk3yxj3a91-weblate-2026.9.1-dist \
  /nix/store/m1q3n20q9svvzwjq9d1f81m6x8z6vh6f-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/rs1s8wrsd1m0f78nscqqppfib5mcalhh-python3.14-netbox-facts-0.1.1 \
  /nix/store/qmalpjyf62283cgacc2dclqk7vcha46s-pretalx-2026.2.1 \
  /nix/store/8jq396gj6j4wghiy6hp3cd97gk0l5qh9-python3.14-pdfding-1.14.1 \
  /nix/store/b28hmclzhm4h4fi22iy5rzbsc8i35rmq-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/iamw0yp9717j8r0f1zg96yr7l66710jj-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/0n8480wb4cdnxsiyj7397q4v0vl6wl8m-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/sbigdp6c2rnxgr7snvbq8r4iyv8czml9-lasuite-drive-0.19.0 \
  /nix/store/dkyda9fvgcv48ixd4ch52l6989fkwhx0-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/l1a1l6cakgzxhw1j89imhdzk9lm0h3ly-python3.14-netbox-notices-1.4.0 \
  /nix/store/ipcn1nhj9fwdqq0k8glynhj9k6drnkmd-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/dzb979vhkc49jpg7wnh0a6gaf2iriadd-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/p79di3dh4v1pjbyrffhg23wz9bjq5sgr-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/iaa0gsqbayf80p1m3p54d7xfs4slkxxk-python3.14-drf-spectacular-0.30.0 \
  /nix/store/9zsgvcm2clwx1q5qfvz562kb67dg6qnr-python3.14-django-structlog-10.1.0-dist \
  /nix/store/xyg8yb9lqfrzscbbqa8rxprlk0izawpb-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/cxqg61xl2p4rqa8sm2hf4syx0ynnb3k3-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/2xrbr0kqcamqy1dja2x7bhr2ddc72p0y-python3.14-django-allauth-65.21.1-dist \
  /nix/store/4h3ghic0awnsczd3i13kkaw7c0vx4c94-python3.14-django-structlog-10.1.0 \
  /nix/store/49j64ma5pxqz0dypb319s8r68hnkwxq0-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/bmpiwj4p8g4d86i4m4jpp9qlypniwshc-lasuite-meet-1.36.3 \
  /nix/store/0iv4f8r934kmdmn7ssr2k5yds0inbcgq-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/96404pay4z5bczr6cg9jycg7s230gpxd-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/94x9hp981g6vs23wxdfgnffcifcd6mm2-python3.14-netbox-secrets-3.1.2 \
  /nix/store/jn10f1flmcanwn5np24yjapjbkj5fv0n-python3.14-netbox-lists-4.0.4 \
  /nix/store/j2i1p4gvmnlvaqvw3yvps703fj6pbkdr-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/lcs1pw6gq0vapq5xzsy8fsb8vy5bg806-python3.14-hyperkitty-1.3.12 \
  /nix/store/namyz1zvccdm9zw1js0njjip1a7sq8nb-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/98dj918k3a5g0dhynksmwxfqq7xznc2s-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/khyda6x2ym26nkapb4hhsxq2diq11vl4-python3.14-netbox-security-1.6.9 \
  /nix/store/krwig556mhp1l4vgr4vngx92p0rxih63-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/1j047q0bh1afn2fhbkrz0242hgkzl6vh-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/lb2rybkq5phxn203vdny8jn869bxq48r-python3.13-django-allauth-65.21.1 \
  /nix/store/v4prab224k8xwjhlif9xl43n3f7vssl5-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/186i3y6jrss66d3r8d5ma8xngiw5fwx6-lasuite-docs-5.7.0 \
  /nix/store/r4lzwkrbpf8p19y9m7x8wcxzcizlsch1-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/b7hy7k5l39da6b6vvwwxv51vkzgbv1s6-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/qfvsi0jiywgwxms8cnp3wlns11xpxkj4-peering-manager-1.10.4 \
  /nix/store/xzcy8xjfka41yj0xr047zqlkv7s1zcf0-weblate-2026.9.1-static \
  /nix/store/213ryw18m4anr0b9mk167wfj6pxk3h4f-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/bi36yamazrc1adpdc323m82vws8c7nv6-python3.13-django-mailman3-1.3.15 \
  /nix/store/mmwy9wckycvami3zl4mccvjb8fm9g52s-python3.14-postorius-1.3.13-dist \
  /nix/store/5p6aph5dmyxy2ar3h4630rhxzg4swn7h-python3.14-netbox-sqids-0.3.0 \
  /nix/store/ryv8lb84wm6zfz585mr47r0jgh941c1g-python3.14-netbox-fms-0.5.1 \
  /nix/store/rjiq4iyclpr8x6kf8k3ys34i9qc43hgh-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/x9rmp3n00ngdgfrr56j5xzbzgpk91mlq-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/wxic8j41i7y59vr7pgd2h6adm565gpwb-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/g1flgv65lwbi599vvnx2a4fyxgc63war-authentik-2026.5.6 \
  /nix/store/5sj4wjw9hnkmapi576hp1kqbpah35m0a-python3.13-django-structlog-10.1.0-dist \
  /nix/store/9gi93zdgvsh663hqvibxlp95dczsqf52-lasuite-meet-1.36.3-dist \
  /nix/store/x6kjiqy9wmivscllchzhgd3rgi5bs1mv-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/kg939cpyk16bv2csybs9nr2i7pqhifza-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/hp0kg8xgmiw93al1qsmi14asph4r8i7d-netbox-4.7.3 \
  /nix/store/k0xgmx8dphg8ic2i8998hmjv787dvy9q-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/pnzg9sjglbcbycg81r9dyxnacs18dr6l-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/hs22rx8qh1dig6qqlazi8r95kb74ql75-python3.14-netbox-attachments-12.0.0 \
  /nix/store/pd0y90qjsw6xgkylj7sp2gifj8y92892-python3.14-pdfding-1.14.1-dist \
  /nix/store/f7xz15acv7dllf9ws6w9hl496gh9h6sc-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/hibj9wlivpdv8chafrwg8nmf3v1lpbm1-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/h8s6w0jpywkh9hfs3fqrx57zl3g4wfs8-paperless-ngx-3.3.4 \
  /nix/store/gzbyycq5vymwcnfk7anlrria5l4kc3sn-python3.14-django-mailman3-1.3.15 \
  /nix/store/45mp74nd2l3lp0vyfxj7pyx6gfzxvd38-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/mhznbcmlfl5vmhizq14h881xa9fxywn3-python3.14-netbox-contract-2.6.0 \
  /nix/store/cny7b0ljlfqkwgs80w0sq813r0najszk-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/c36msg8d3dfqjg1g49y20f59w3cn8wlk-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/xd68kmv5jbylxi61cxdid2lgbrdhfi5m-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/4cv2gr37nvplkccq731a76ql1zki7ib2-python3.13-drf-spectacular-0.30.0 \
  /nix/store/fzpwlmmwdxw803m9sigcrlyrsic9zrz4-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/r23kl4a564l933l7a3f3zpf9cvbq5cbn-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/hc8z2qxz3ikkggz6qkjxrw5gn31z6ffy-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/x036n5qsxqdlbnlcxhdqnhbhaz2g3w7g-python3.13-django-allauth-65.21.1-dist \
  /nix/store/bfvkcmcx472b3mhb019mpfb4vrrahgsm-python3.14-netbox-lists-4.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h8vrx4sm38sd6s8n6vk2ccq0gscrz3b-python3.14-hyperkitty-1.3.12 \
  /nix/store/3nrpg62lv12wfpbxi4rky3czmfh5xzjg-lasuite-meet-1.36.3-dist \
  /nix/store/n27qkng9z6mp8ldjik9v6s9ai9h7kiv5-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/kvqj1mpgp7jp5b1h1qn2464m7wr5k7j8-python3.14-postorius-1.3.13-dist \
  /nix/store/7w604i1qwd24qkpjjvz1bc2ijcr5jdw2-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/paapvsk765ps6bn2fhbx6vigddgck0y4-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/v4n8kyih4v64srzvisd9v5b8sv3f9gpd-lasuite-docs-5.7.0 \
  /nix/store/pr1lprrfid1kiv55is3zc08pvw1mm34j-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/csl1h3igk24qqzr5w12p476qsiywpml4-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/33lb24k3379nwcp4lrdnijzwiar5q1lj-python3.14-netbox-lists-4.0.4 \
  /nix/store/jsx0hlnwzhlhwdj7c2ri11xfwb0pxyvq-pretalx-2026.2.1-dist \
  /nix/store/zccj5inbrkr8fx26r30blyw4cygz9jg2-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/480k7zggw918wrqi27njrsrh55b5dakn-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/3fpsji17d87gc2saarhyvprb03ir7xg2-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/61ngv57avn1cas1ykd74f3zy6pg5np3s-python3.14-netbox-routing-0.5.1 \
  /nix/store/4p8wwh4n9qxlg83pxp4m1jg4zlr53yfn-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/fq1dp6cnqbcx6ag9czlcvp7g9xranpdx-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/vfwpxm67l7mbpzay3csj0f876spjl6cc-authentik-2026.5.6 \
  /nix/store/69qs1vshq0v4rvaidnn05lxab1pgs9rl-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/ghr4a13cszx320pg8kbs6rgacxqjjgyg-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/fbf9c8r9r1vgh9dp23n8yc7ajbkwb00j-paperless-ngx-3.3.4-dist \
  /nix/store/vlpv9bdk34fwg8nvnlslf167smcl61q6-python3.14-django-structlog-10.1.0 \
  /nix/store/k4gf3g6rk0bpwmyvjvzr2ydfhkdxm4gr-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/lyxsv5yh0s8p6q4n3rr76h8sba2vk2bb-python3.14-drf-spectacular-0.30.0 \
  /nix/store/8cbhhbynhi2q04hcczxl9i6cf4js5kx5-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/ns697f2611klcyai5fjsn9rpppgnncqy-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/6blkpfi53qc2waihjqj11k4si6kpmqi4-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/b3213vp57nyx2diszp9sd2h9zr38mxpb-lasuite-docs-5.7.0-dist \
  /nix/store/zn25k3cs93rqgjn2g1lqcb9rk4swg3rm-weblate-2026.9.1-static \
  /nix/store/1gm4sjciwry9v8ha8406nlvlpdydyf66-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/9i2q2lq0gx9xndjd63gpghpw3y7b2vi5-pretalx-2026.2.1-static \
  /nix/store/82nxqxh3bk986d6dmg9d4l41rda62r4p-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/80ibfbrywkb62qvspfaqgcbfs4fl8ifc-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/j758vdp85jx329wabqlwfij21f7srbh6-python3.14-django-structlog-10.1.0-dist \
  /nix/store/mm6zyyqpczy3gyf78q0nngr0v922avw7-weblate-2026.9.1-dist \
  /nix/store/9nn42xk5r47wj45k635j3lf4mlnypsrg-netbox-4.7.3 \
  /nix/store/v51i209n2bg4jc02lwq2dw0lqjp5n09a-python3.14-pdfding-1.14.1-dist \
  /nix/store/0fmrqxb4hdanzvp99294jkc7dad326v9-pretalx-2026.2.1 \
  /nix/store/3j00c5kx2av37yscr98r5dx95yyvfxrj-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/b2xv7r70a81f6z73rj1fa52lqldsifvg-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/ncfbv99vc9ng8zzv1cgr6djx9aiq42b9-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/4iiq14qmzrqjh4q940kpbqn65xi0f83f-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/xxpn7mpy2x5bzrzj47p9v57qh90crsa8-python3.13-django-allauth-65.21.1-dist \
  /nix/store/6i1p14fw8xacpw0x4vjnl789gc69aqv7-python3.14-pdfding-1.14.1 \
  /nix/store/1jb2959i7i7hzn9i1qhqf1nllp8ssq53-paperless-ngx-3.3.4 \
  /nix/store/nav9bslkaczjypdlm3jxjiv61gdj8749-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/f62bmlmkbd2kqznz8s8xsmc3mh8liy9x-python3.14-netbox-sqids-0.3.0 \
  /nix/store/bnxdffy9ziqblg5lpc1rsc3yvnk85xyz-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/m03zvc5fnyijz3vbkpiq286m0mp32pgs-python3.14-netbox-inventory-2.7.1 \
  /nix/store/87i77k76r9p3q6bnzifzvwkqk28vlr8y-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/pfl0szxjljsv9ky89gr6zgbc8812mgaj-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/jlmk4r9fh4l9ybmclvz4mfa0c4pafn1w-weblate-2026.9.1 \
  /nix/store/yv6wn11wwmixiz7hf9jyas5c046hk1i8-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/n11pn5xv6ryh6g1hq9kkyvkipq4sv8j7-lasuite-meet-1.36.3 \
  /nix/store/nklf5r1jlnzaylb7w4yqwj8lh88h7zx5-python3.14-netbox-security-1.6.9-dist \
  /nix/store/7iz8ds3dh1f5c88v6whn4b5rfn436s2m-python3.14-netbox-fms-0.5.1 \
  /nix/store/7mil3sk2ld9pzw3qb683466kzbbh4hr0-python3.14-netbox-documents-0.8.5 \
  /nix/store/9c6sb0fblnyl8phaqrmmy4wf3kpwzdab-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/n5z5yfm7xf20bzv0f9kgrsxpmzkhs689-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/ing1pvjv3yxxpfr4fz25jiyi4i1n8ias-python3.13-drf-spectacular-0.30.0 \
  /nix/store/ylpgmxslwq5r3v2swjanqik2q33v1i8j-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/mizmmsyfhlrvnad1z5wiix62jhppcj2v-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/p8348a9ynmbx69v80vmyny51xdpqwyz6-python3.14-netbox-notices-1.4.0 \
  /nix/store/81pvkrjnm2nxmzlxpp3c5jwqpyq4qlj4-python3.14-netbox-wdm-0.3.0 \
  /nix/store/6hwvv1y98628bg6lj1725wfm9ri7ldi6-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/9hqcidmajwzh3nx9r78rk04q9zxdl88p-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/zmd932klfscs8w4nb0dqqzk3igksc33n-python3.14-django-allauth-65.21.1-dist \
  /nix/store/l1fnd4advvafa769bkr1xlys2iypgz8l-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/plw4qnkmkhjsfx8m58girydn7igv56n5-python3.13-django-structlog-10.1.0 \
  /nix/store/r6lj6zyc524203n9km22dcpfrhb63xvw-python3.14-django-mailman3-1.3.15 \
  /nix/store/hgkh9gbf3krb1fhi35mmfbyz51zr2sjx-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/gnys949202iq9drcpvysaqzrf2l45cwm-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/0n9rm63jdz2ykaw3kr15naqys7n41amq-python3.14-django-allauth-65.21.1 \
  /nix/store/hxrqvcqz90jzzmf88nk3pp6qgwynxy4s-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/jjmxab355d12468x5qcagas1rldwirsm-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/8771lw5i31jsqkkd4fxhd96pfpqxh40y-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/xr9pr96kn3k811rpja6skx8wd53xwzil-python3.14-netbox-facts-0.1.1 \
  /nix/store/9r7gznk6bwgdgcw09n8idvmrh5z9bj0p-python3.13-django-mailman3-1.3.15 \
  /nix/store/dyy6fm88ijhqgnz19k3977w0mwv2rdgi-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/rk3gcm0fmk4zs5zbjs8j9mj4kaaxxwsb-python3.14-netbox-contract-2.6.0 \
  /nix/store/2n6jp0iy5fflf1k3g8b8gmvsy3j495ah-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/k2x5hirlycck54c0ps9i1f1gyf2ivwqk-peering-manager-1.10.4 \
  /nix/store/wgi4j3lacrck5wwr4aiqghxzfqv69jf7-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/721fknfk9vbp5hw0j4vnspwmi5990nnc-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/d3vj8lbcd2p8qq3gqh7gk1qph5x5557b-lasuite-drive-0.19.0-dist \
  /nix/store/4xgxqcyxqyxbkg122sib4n1dplkiajqy-python3.13-django-allauth-65.21.1 \
  /nix/store/gm8xqnx2cq58s72pfc7hzi98pm75c6a9-python3.14-netbox-secrets-3.1.2 \
  /nix/store/mshr158aan7m6ai14zk47n4ni9b5px2b-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/jchj13xy93kp9c4lacc7xgzaii0jkfwd-python3.14-mailman_web-0.0.9 \
  /nix/store/bnlazvbd8rpgnq2fnjg3lngx5gmb6xf3-python3.14-mailman_web-0.0.9-dist \
  /nix/store/blk2alhh1ija01sxg6jhmwswhbnckwqv-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/pprxrsn29fbdng2mb0h8md09rjrif57g-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/vv4fz140jj7zqpskw5p8q8wic8jjfxd3-python3.14-netbox-security-1.6.9 \
  /nix/store/ixm25dag499f6kh891pp6q0hd44mhaqp-lasuite-drive-0.19.0 \
  /nix/store/v35vqna8dz8ahhvpa6ag6igl9s3rav81-python3.14-netbox-bgp-0.20.2 \
  /nix/store/s4igsacy5xq5rsl3pma7dlrffcv29bl4-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/lrzsvdsfppqn4g0aq7wff1spac3fr31l-python3.14-postorius-1.3.13 \
  /nix/store/mqkk0zr4ryykvfwbzh4mb848ky9mfj9n-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/njydccr7ydzajbkp4dxmhag7mi23bz4i-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/gbvjvbsama6qay7isfr7vb5bpsal38cm-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/5hp1ll414spyiv1cnvdih0irzgraxvsc-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/p7rpa2y9fqpyaj6g6y7ck721vsgj5rmh-python3.13-django-structlog-10.1.0-dist \
  /nix/store/bg6sh7ycmly94z7gjmic55jy6acl82rx-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/h07hjswmwmg805d46wn3jnyc2hlf6rvq-python3.14-netbox-attachments-12.0.0 \
  /nix/store/bh2iqsm677yb1xymgr5mm3frkv0370g8-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/ab09aagcq3qfxh5935bz2jr15aij10wg-python3.14-hyperkitty-1.3.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v998811ik9s2y994fv25brzabfbdqsjh-python3.14-django-structlog-10.1.0-dist \
  /nix/store/0ngn50r4113phjfql77lvary7h0i7nqq-paperless-ngx-3.3.4 \
  /nix/store/c97hnr4fdpal8x4j8fnqv9sa8q3h80m6-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/7gqwaf7kc73dfc0sxmpbmah4jzbg3j04-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/n3lbyg5g4nmia0k993vy78g3axz536mm-python3.14-pdfding-1.14.1 \
  /nix/store/d47kjpqgh3mvyhqrxwmi6jqa1kmf63rz-python3.13-django-structlog-10.1.0 \
  /nix/store/cm4vpfbwig5yvi2fcam4m9pn53r46q6m-python3.13-django-structlog-10.1.0-dist \
  /nix/store/yw65dsfl4mk3pjr05bg3bmayc1hil0cm-python3.14-pdfding-1.14.1-dist \
  /nix/store/99258klfphc4jq7a2q8q9xd7l7sbbnxh-python3.14-django-allauth-65.21.1 \
  /nix/store/wjxkj7fhkbik96l31z8rrsm33di05y4b-python3.14-django-structlog-10.1.0 \
  /nix/store/rry2rj5sbarbcqr1dnggyhlr8x7872x5-python3.13-django-allauth-65.21.1-dist \
  /nix/store/bi6z8pcnz9cyf4vdy42wp9b0qymk8mp6-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/zk2ak2vxk2nv1nw9a10mzpdhvsgz9qfc-python3.14-drf-spectacular-0.30.0 \
  /nix/store/ayp2j20av9i4xsdff756ji5sjcrh4n68-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/pr7gk9kkv4lm1byv8fr36nicx9bi2gcy-python3.13-django-allauth-65.21.1 \
  /nix/store/9c5dm9982hhb4m1pa7lvs6in5vgrvlpp-paperless-ngx-3.3.4-dist \
  /nix/store/ycv4a5dw55n46g74dn7lsrkkdfw1fy3d-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/0f1wndh724l94gwvh3japazd617kyc56-python3.13-drf-spectacular-0.30.0 \
  /nix/store/rxr9ap4dy66fm9yn5s6fnbpxsfgii0j0-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/gwsm2krha9ls8qsw4ybsg4blpa1gjagz-python3.14-tandoor-recipes-2.6.13 \
  /nix/store/6q988dx1wv24kc7x6nz0d8qqrq48cyl3-python3.14-django-allauth-65.21.1-dist \
  /nix/store/04n7mzps8s70qw0mx7w4pn3yvn6kvcrr-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/ybf7jw4zlj6sj34d3cxrhqy5mc3yqmp4-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/gcy53n697knkdv3ls03azmqyj25jbm20-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/p2k0xpmg54c1zk3wpi9cgxsr2ikji0qb-python3.14-drf-standardized-errors-0.16.0-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- froide
- inventree
- froide-govplan

  :white_check_mark: 54 packages built:

- authentik
- lasuite-meet
- lasuite-drive
- lasuite-docs
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- mailmanPackages.postorius
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-topology-views
- pdfding
- peering-manager
- pretalx
- python313Packages.django-allauth
- python313Packages.dj-rest-auth
- python313Packages.django-mailman3
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-mailman3
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
- python313Packages.django-structlog
- weblate
- paperless-ngx

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- froide-govplan
- froide
- inventree

  :white_check_mark: 54 packages built:

- authentik
- lasuite-docs
- lasuite-drive
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- mailman-web (mailmanPackages.web)
- lasuite-meet
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-topology-views
- pdfding
- peering-manager
- pretalx
- python313Packages.django-allauth
- python313Packages.dj-rest-auth
- python313Packages.django-mailman3
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-mailman3
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.django-structlog
- tandoor-recipes
- weblate
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 13 packages built:

- paperless-ngx
- pdfding
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-structlog
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
