From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: 65.19.7 -> 65.20.0
Date: Tue, 20 Oct 2026 01:27:09 +0000
Message-ID: <575533.c6281161644@nixpkgs.nixlore.dev>
In-Reply-To: <575533@nixpkgs.nixlore.dev>
References: <575533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575533#issuecomment-6281161644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ebb873b`](https://github.com/Defelo/nixpkgs-review-gha/commit/ebb873b555f990c1b2fc62003aaa9a218712efac))

Command: `nixpkgs-review pr 575533`
Commit: [`47dc23536f0383af79d521f691c09706726948e7`](https://github.com/NixOS/nixpkgs/commit/47dc23536f0383af79d521f691c09706726948e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47dc23536f0383af79d521f691c09706726948e7..pull/575533/head))
Merge: [`22f80f55857abf726af863a1deea10f67cad20c5`](https://github.com/NixOS/nixpkgs/commit/22f80f55857abf726af863a1deea10f67cad20c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39333810338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfxqz4zhqwy1bl2m739biapmy1yp0fq7-inventree-1.5.6-dist \
  /nix/store/kx5j1ph364lsy0nx4xcm3s6ykiw32an0-python3.14-netbox-inventory-2.7.1 \
  /nix/store/7p92gbsq6wcmw3d63l4svk7vp7byy510-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/bx6ylng941sk9rfw0mbaj022c5i7afgp-peering-manager-1.10.4 \
  /nix/store/id1lia8c8dghyf7m89xcz08g0ybb7z6w-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/kczxxlmaxggg6qrxfbl8c9jkz5m61yw9-python3.14-netbox-bgp-0.20.2 \
  /nix/store/f900miy94w721s7phfwlbcbar3y09h8m-python3.14-django-structlog-10.1.0-dist \
  /nix/store/c11k35pl828q5ccgidr35xagjqj7613c-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/hjk41p5sx6zb6fcph31nf7xayj8pydxf-python3.14-hyperkitty-1.3.12 \
  /nix/store/msdpajvi0m190x8r0w8fwq729md5hm2b-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/vjslj5b7h0zm1n1zy79z5abn040ig6hb-python3.14-netbox-routing-0.5.0 \
  /nix/store/6f45sjprhqhs9nl40jrwqlb1b3568a4v-python3.14-netbox-wdm-0.2.2-dist \
  /nix/store/ahiw0pfi471wssy7s71g4fhy0x6ny9sz-python3.14-postorius-1.3.13 \
  /nix/store/k3a4dvmjkga1schbbz1mk42svpgvlv9g-python3.14-django-allauth-65.20.0-dist \
  /nix/store/qp373r22x31qmbmsl1ic7wq7cc7n9gbj-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/nwmvy4pn469rbz9x3f7jx7905451fydv-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/4wvsly9fvhv6218jp1n3arj80mrbw1q0-python3.14-netbox-documents-0.8.5 \
  /nix/store/sd3bn3r5sfrcsm8igg3gpp0ab2lmzd57-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/zk4bvpys7grfmkjb26b1l30skyzcfn1i-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/957j0xjmg0npsngyjqdil2c7nshkcc04-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/pdg32szxcab9ji7r74yqfsxkzmidmj1c-python3.13-django-allauth-65.20.0 \
  /nix/store/gycb9qgysla9wsvl8svxa2r0qa37ssq4-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/z4pc7yd0bhmz3ijf8k0sc4zbaqrs892l-lasuite-meet-1.35.0-dist \
  /nix/store/zf3amwa7xba5sg2bmg4rjys2xdh80bxx-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/i3gp24ixh5fdqzk8j3r5gzzrajc6gpxw-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/qj27wxd0bnmyy4v5pwq3nvf6s7kx28y4-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/bshsmxj0yrchgmj1lq2q8p67314cqn9a-weblate-2026.9.1 \
  /nix/store/b2pchpzp4kx26x34hqlcnwy3mav84cj2-python3.14-pdfding-1.14.0 \
  /nix/store/fd02d7239fpcyz5gxh7z0zqq6kzyy8py-paperless-ngx-3.3.2 \
  /nix/store/cygn3msr43r5jx9vfzcpf8hl6lhplvlq-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/48yf108h70s8jmmprcb1wsn0r298nppz-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/ady1inhi4n4hvg9hmfz632iz2f1k7vpn-python3.14-netbox-security-1.6.8-dist \
  /nix/store/d9n8npicxpqffhd6zaaawrc1378bf8ab-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/8pqhccdrgs6k3mdcnz3c08zyrnzmfjka-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/mb41gzrw2bjwydbkl4qra12v2qz5f8rq-python3.14-pdfding-1.14.0-dist \
  /nix/store/d0cw562jf2kg8wlyp2k44qwca236pwsr-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/752bnb7lkabmvffm9dmnlrwqlahlv486-python3.13-django-structlog-10.1.0 \
  /nix/store/6fnqbahdqqppd0qw9kgsvmm0lfg08q8m-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/hxsgq6hhg6qznla4kg2nfm5p06kli8dj-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/yv9k052k5dc6a33kism19by5vpfp0gi1-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/q4l6q7fzq0f9qnnlgy3m15ziqbbvi2i7-lasuite-drive-0.19.0-dist \
  /nix/store/0vr2biavi0ygqnc1fv91p0chg5p6gd6m-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/2snp3qby996wz15040b5vxjf2yv8r7vr-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/fdgzmz4k4rdx6pvr7vgp3ja0y7brkqzk-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/nrn24ajrhclgdygzh5pswc2d7q6456sg-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/nh63z9sp9i2gzlfvhnwv8m6s99ahpf9p-python3.14-netbox-sqids-0.3.0 \
  /nix/store/mqb21hvnfij3ybyyk1pl6396pqq29wcm-python3.13-django-structlog-10.1.0-dist \
  /nix/store/dqgphxlh4xi3d88qhimyj47hbnrsq1rj-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/nbhnbr648gdpfswb4f3pqazrsyjqfp3q-python3.14-netbox-contract-2.5.0 \
  /nix/store/ib8gld370v6v7n95mprmclgn2rra6170-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/ihy8akh4vsbzfzzykv6mx17b7rqg79fz-inventree-1.5.6 \
  /nix/store/rzlvrzb12vqq9pf4yw850wk1kmli8klb-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/sddjaj4ic898zgmm1xmb5kygny19cg7q-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/fkdx96ngdn3yb0lj4kl8qklh7s63wzrv-lasuite-drive-0.19.0 \
  /nix/store/d963plgifivbq7g25m82brcv67mkw9wz-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/nkq6cj6cfyj2h40s92826sqww41m9p09-netbox-4.7.3 \
  /nix/store/mnq1gb1v0l9hd3p26g2xi03b1gllxlhp-python3.14-django-allauth-65.20.0 \
  /nix/store/xgp02cx3nnv4h9ch6qcrqc892lsz1x5d-lasuite-docs-5.7.0-dist \
  /nix/store/1f68hhry3z0mprb2hzv2gfg2zxcwgw6c-pretalx-2026.2.1 \
  /nix/store/ccr92j0m8lzrdafv3zxky6rshwvf3hv2-pretalx-2026.2.1-static \
  /nix/store/pp3np6jh7ck0m33d4dvsswbvcjr3rbrm-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/g0m0i1fwbiddayx773hw1rjg9xl0r905-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/jym4h74a47dcl4hqrswl9734ah8fn78q-python3.13-django-allauth-65.20.0-dist \
  /nix/store/bhm5mr0a40wsj2x410vybbnfvk6w4a5k-python3.14-django-mailman3-1.3.15 \
  /nix/store/8z57x4722yiq9ydphrjnylgpb7qvpljv-paperless-ngx-3.3.2-dist \
  /nix/store/gkhp8alg1i3fmx2s7l0jwaznlwlllmcn-python3.14-drf-spectacular-0.30.0 \
  /nix/store/h9gnd9hcpns3hlprqai1crcbc1m92vb8-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/djak1xi3jc154l50yv672krlgf03b54b-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/yq9w9sa2mqfi2ngnsgj86bi9m6wqfmg1-weblate-2026.9.1-static \
  /nix/store/6llcrrgxyjns4d1szghb1lg8xjp40xpm-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/phg093k9k31gjilpd5xhpfmvpb5qbkhd-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/f0465hlffh768khlbb2kaywzxqghg6nk-python3.14-netbox-lists-4.0.4 \
  /nix/store/xkwp3gbr36207d66qlmrgqv145v8fcln-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/c1chlp5a8k9752fxj23w3rny96f5alli-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/bigbgry49bahc02cvw6n4ngb19897dc2-python3.14-netbox-notices-1.3.0 \
  /nix/store/4afy5awz54vdhs3h968nggh72c94p8s8-pretalx-2026.2.1-dist \
  /nix/store/h7rx7n45p03hv9m5drrq2r6l9x9hjz5g-python3.14-netbox-lifecycle-1.1.10 \
  /nix/store/v2bv12mfd62rhr1wigwlgj36w1bl3rcn-python3.14-postorius-1.3.13-dist \
  /nix/store/2s9jdaf4klbm66zw0hd3zw3dqxfkbyyl-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/a1wv39gc5dr25njrpls4p4fal3k4c81i-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/140jvgv0s14pwxnxqx157rl26lv3ascw-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/3hyq4bb4zz35ic2907296z0f7hiz91dn-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/8a2dls6772zf99qfp6ylr8fyiiybhvz4-python3.14-netbox-fms-0.5.1 \
  /nix/store/zg07cxq0z4x4y0i2qx0lfwik0f12796r-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/a1i45fh8crfqi1ljhld79pcdvl690jbc-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/j972zx795rh8n2w1bm0y62v50fga0ps0-python3.14-netbox-attachments-12.0.0 \
  /nix/store/bk3wb09s7pzdinlv64c2hs7ihksmav0z-python3.14-netbox-secrets-3.1.1 \
  /nix/store/wg2yh96q7d22ys0g0pdpsh8ckz14c91y-lasuite-docs-5.7.0 \
  /nix/store/ljy407l0fi9f8irqgk5sl35i555kvbw3-python3.14-netbox-wdm-0.2.2 \
  /nix/store/48f008myc8lhxy6ksxr74hblggxl455n-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/di4n1wxjdjgwqs5q030ia8pxxq7ayfhb-authentik-2026.5.6 \
  /nix/store/wjy2jvh6zv5pi9b70xsrap8admip04z6-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/wcq41c6g4rf4i9cwlc6s1aivdqfjnk4p-lasuite-meet-1.35.0 \
  /nix/store/yfznfwxd4nsigx149jy6q1v209pgf4g1-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/8ndgqb994c87yh4cbg1npqb9zc6sgmy8-python3.14-netbox-security-1.6.8 \
  /nix/store/dagy20h7flhjs0545409w3s0iqsvdrc1-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/lz80p7y1cw9cmy3prn9fl0z9ynwnk7b3-weblate-2026.9.1-dist \
  /nix/store/gi10ala95r30zibqv4sckhhfvp9vjxxy-python3.13-django-mailman3-1.3.15 \
  /nix/store/k3x1rgh1s2hqwd12n1ws8971xvpd4xab-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/980wic525nkv40cd12pbmzq35h7lzcx2-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/xal4g6vv92p6knxji5s5als5viqvi01p-python3.14-django-structlog-10.1.0 \
  /nix/store/5d8zvckj18vkm2w48f39dg1idgpfhq6z-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/3c4al47449z0j728b9fz67lqh4x7gj5m-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/iw28q1s3v84vvknwngbkc3zj03p2icn0-python3.13-drf-spectacular-0.30.0 \
  /nix/store/knjdfy5jgr1rgcna1msxvqp28b6zsh97-python3.14-netbox-facts-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bq2rbjnbjdmqjkixv43r157zxpd35wnb-python3.14-django-allauth-65.20.0-dist \
  /nix/store/xmd98p8z5d9lah5silykcavvxa98cn1c-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/lq2k9bc90lwpnfdn4804xvhhvsbmi2z2-python3.14-netbox-notices-1.3.0-dist \
  /nix/store/1926vpd9wbbmyyy9n6zkxc76rw2283dr-python3.13-django-allauth-65.20.0 \
  /nix/store/i4iw5b7c3sgvk44dfr02fqbc4ibgf58h-paperless-ngx-3.3.2 \
  /nix/store/8jn7yf5v9p990qldksr5yarpdwwf7c4l-lasuite-docs-5.7.0 \
  /nix/store/q3wda4kslyliy3ymzk7lixckwnk763x7-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/m6ibyadp86mqvnnf0s05qmp3a2537zar-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/3klapgwg6317zkk502yafwvzsgy3c672-python3.14-netbox-routing-0.5.0-dist \
  /nix/store/vwmhbxrd18hmiyal54zjadd6zprj5yl8-python3.14-netbox-contract-2.5.0 \
  /nix/store/27xy5v4s3xbj4cg5j5i6r89w49vf36g5-python3.14-netbox-custom-objects-0.7.0 \
  /nix/store/ywdflxqhk3fpfwynj6fd8wcbkiwqaqky-python3.14-netbox-fms-0.5.1 \
  /nix/store/gszm820hkyc4g75kqr89njiwj7vy1pw0-python3.13-django-allauth-65.20.0-dist \
  /nix/store/ccfz45f0ci2b0sa0jk9sz5yhg7pxm2bf-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/knxyyjkph0bn01r5964362cq2mcv2zb6-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/00s1xny94cknjd5xrpcxwj7143mx5d9x-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/s42p714a5zjl7wh0w55pcnlkz16kfcrx-weblate-2026.9.1-static \
  /nix/store/2df4p5yzsigwpgcwg6bxyf59v108bbwa-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/hs14kdcb0z5jixi7gcxs5xa1jjrsas67-python3.14-netbox-secrets-3.1.1-dist \
  /nix/store/mkd4qf0yjdcnrymf269ap7aq0cz4wyn9-python3.14-netbox-wdm-0.2.2-dist \
  /nix/store/2bvs7q09fddrgzq4axxsgz87rnic9lf9-python3.14-netbox-attachments-12.0.0 \
  /nix/store/2cxqbh0b0gcxqqa8859f5wxl32ww4g19-python3.14-netbox-data-flows-1.5.4-dist \
  /nix/store/xih3zw325xpbpigrdxx5zwp34zvg0xyf-lasuite-docs-5.7.0-dist \
  /nix/store/3xgqjvmdbgkipqhjrv7a7wsdra8asx16-python3.14-netbox-lists-4.0.4 \
  /nix/store/rc48ik816jhy6grj5rfal6jrcyj02r2p-python3.13-django-mailman3-1.3.15 \
  /nix/store/05ssda0hq893b8kc38f281zj8dqkv973-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/mqh44mmmajarpd4xkw98ya2nrfia4126-python3.14-netbox-contract-2.5.0-dist \
  /nix/store/j8kxhkxwvwlyhrr7vb8wzczwikx4svih-python3.14-netbox-security-1.6.8 \
  /nix/store/qhspnxjpdsp87p5jxs1jnjmjr6w4ky1c-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/mnqy3q6ngxn133gl77dd3skbwxdwhcpc-lasuite-drive-0.19.0 \
  /nix/store/yakkz0d231ia3dg5asgb5ik55yhvbnsw-python3.14-pdfding-1.14.0-dist \
  /nix/store/pg88dr2j66bmqipwihhr91g21pzfz5bq-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/s0ma7zk14l8kw15lr98jg6vyl7g0y38q-python3.13-django-structlog-10.1.0-dist \
  /nix/store/0is1hlz90y7mkyipp0x8zx04y7zg4x0z-pretalx-2026.2.1-static \
  /nix/store/2s6sqm72llh2x1q3n6ahvcqhg5f8xmqq-lasuite-drive-0.19.0-dist \
  /nix/store/g7q59b2srmcxaisz4bazbjmlmb9x1jp4-python3.14-pdfding-1.14.0 \
  /nix/store/3kp07ankl0gcp211i072fh3r24yqshrw-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/j9d0mdx7si4vf2vgks4vgy394nnnx2b7-python3.13-drf-spectacular-0.30.0 \
  /nix/store/c6pd245rxzdfjdbwh4g0gpvqamfnjlka-python3.14-django-mailman3-1.3.15 \
  /nix/store/6fd53sfpza89if33idiqlfhy4dyfxfjs-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/gn8mlm8ivvqaxwlmq3ngbwc1h6s20455-python3.14-netbox-security-1.6.8-dist \
  /nix/store/0fd0baji68n1aqxwcdzkkj0kl9fyhbkq-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/jrm6m6mhd6lsmkhq7gf5qq52qb5vw1zc-netbox-4.7.3 \
  /nix/store/jacwnvp9gmaq63chznflh61widfnghmy-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/7d2q913aws91iwbg6iqnlb2d1jwgly31-python3.14-netbox-secrets-3.1.1 \
  /nix/store/2c900z2955v8jqgyrhlv2xyqb6hsqhqi-python3.14-netbox-wdm-0.2.2 \
  /nix/store/wlngw0wcigghfivm0hgrfyx5kbv06v7m-lasuite-meet-1.35.0 \
  /nix/store/dhdlf8nk3mjxpzdk5kfv6r6hcarcyijc-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/8z37kjhj95k9d5sd4rzqpsqhkn6l1ccf-python3.14-netbox-bgp-0.20.2 \
  /nix/store/32m9rs0gc0nbz5x9lnjvww9jig7qn47r-python3.14-django-structlog-10.1.0-dist \
  /nix/store/2546zyz7d1r80al32an3gznwxmn2jh5v-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/lx2c58mdhi838rs5ld61n797z1x56jv9-python3.14-django-structlog-10.1.0 \
  /nix/store/mkbvk9svzj4iqpq4jz5ypi1dinb0dsn7-python3.14-netbox-sqids-0.3.0 \
  /nix/store/i6008winamdd2jihxrfzbxz86dsbckgi-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/ab52917bf1mhr909zvqa2wpx8jayb4b9-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/cjb4kdmglv530cgyfkxvr3br9wylkph9-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/ra74q0yz20hbhpcp8wyj2bv9sm9ci7cr-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/3di52wb9d5208r4nc4f5y5dcjfk7axb3-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/nq23hjlhj607p3p1maccv5fa129lvfv4-python3.14-netbox-routing-0.5.0 \
  /nix/store/3jbaxwd9qia2wwmgx60b1x9afl196y0r-python3.14-drf-spectacular-0.30.0 \
  /nix/store/7xydnf20js21jakg3pb72mw0nvkkg9is-python3.14-netbox-custom-objects-0.7.0-dist \
  /nix/store/2xr3pd8jf5nxy4w411fbnjlrrfjsxbg5-python3.14-netbox-documents-0.8.5 \
  /nix/store/splmz5wkk3774rw11c2m7nkd0yskbmrg-pretalx-2026.2.1-dist \
  /nix/store/prpi1d122znysc3v6qv0r54c3j6yssr0-peering-manager-1.10.4 \
  /nix/store/bm5054q960j6075qjfb15n2gmcfynpcs-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/ada20q64jvnxjkywjxpaki3mn1aa2rxh-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/734kbfal4rka6b71p35ig7blq2yaq9pn-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/y516xqcdjgvwljc8bk56vxw47aplk1gx-python3.14-netbox-notices-1.3.0 \
  /nix/store/d5qapd62zgva1pz7hr8pnmfbjdhi301v-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/xxammyn4qxxk19v4p6z4hwqw6ql60r6c-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/450mszgsfymvc8rq7slkvma8fna3gma3-paperless-ngx-3.3.2-dist \
  /nix/store/m0nrc9xbq5jrancnlacaqjs3hqk8pwvi-python3.14-django-allauth-65.20.0 \
  /nix/store/cbqgv9fx0xsjq46k38pmkgmsvgs0d3g4-python3.13-django-structlog-10.1.0 \
  /nix/store/9wfijrzj8xxxbf7174y0krxq9b3njp7d-lasuite-meet-1.35.0-dist \
  /nix/store/n6s85gcs3mp2r3mn3l4cahpb127qvks9-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/j0b37d3v9si49xn35wzjb6jsfd9szavs-pretalx-2026.2.1 \
  /nix/store/l8nppjq5rg7zby5swqq7wnb6j9nykxjj-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/ax7k0h3d4naa5wcwg58g14m8jrph1gjd-python3.14-postorius-1.3.13-dist \
  /nix/store/9x2xlpcx73jcdlfr7xqmm7p3l6sd7h3h-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/m7vy5nnajlwa27svf0spz803mschb87h-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/vbn0366naqx30c42y8gz37hyjqg2q324-python3.14-postorius-1.3.13 \
  /nix/store/vwnzzpp28g66bza3zydhiw05iib0l1bx-python3.14-netbox-facts-0.1.1 \
  /nix/store/n1xfbnva0ng7aj7ky627wq5npy9i5ka7-weblate-2026.9.1 \
  /nix/store/c73lpp3xmfr4x75rmy80ch7md58jgh9j-python3.14-netbox-lifecycle-1.1.10-dist \
  /nix/store/32xb15624k85qiy33c5i4x69l6kcrra8-python3.14-netbox-topology-views-4.7.0-dist \
  /nix/store/qq9vc3sjl2w5x8d3z5nnp68lj4sg8l7h-python3.14-netbox-data-flows-1.5.4 \
  /nix/store/zfa0h0ydm5vlmq98mvr89z7css410il1-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/6dxwgm7jgx7ilp17wzhmf3anziz0wpv1-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/v3caqh51khgxf7ngr7i5k6irhi4w4xny-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/kvpss3f6w8az334pzrrmwmd1s0sf6lfg-authentik-2026.5.6 \
  /nix/store/rchnayrk59gkjxvzw8nhpmyglr5rz9iv-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/wlbq5wib56j58f1ss4rv4ndmh4z6jh6a-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/qackgfmyk4mlj7534y25c209pvvczl76-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/4ikv4g10v84zy1vrqlcisq0zcl24cmng-python3.14-netbox-inventory-2.7.1 \
  /nix/store/a49ghxlr8zrzbpn2cqzbhi5mzdv0341l-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/71h2h99djkc7v05avplbxplnva435r8r-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/vkv0i6fsrx3j7kmf87mc6fbb8a3i1aqg-python3.14-netbox-topology-views-4.7.0 \
  /nix/store/1vl278wz9hal9jp1636591n6kgwr2sh6-weblate-2026.9.1-dist \
  /nix/store/q5spx53y4kf646hpkssqggr3bw7fvqkx-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/qz64v155ias3m7v19s7n1pxa7nn6g3j5-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/5nw9mvl7b02m4a0wk8432iakd9ihj3kq-python3.14-netbox-lifecycle-1.1.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wrbflx1cbdgijszdriqpywy5yv7icfc3-python3.14-django-structlog-10.1.0-dist \
  /nix/store/9zj4g5v6qyawga8y185gkwa9hqrs0ds5-paperless-ngx-3.3.2 \
  /nix/store/61l7yn8wqx3imqramcg0qkf8k03qqdg8-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/n0nq2ns5jir82iig6wjncg1whhcv0nkw-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/mq623kgqasxxi56ihr9779a3pxfah6nr-python3.14-pdfding-1.14.0 \
  /nix/store/yniic1sshkc81742p70px87729v9aqji-python3.13-django-structlog-10.1.0 \
  /nix/store/gv9l84d4djvxzvk9h4krmai49k3z4lbr-python3.13-django-structlog-10.1.0-dist \
  /nix/store/ivprn5vmvz7m7sicl03g8p03dfwksh9n-python3.14-pdfding-1.14.0-dist \
  /nix/store/k1awyhpjvijh6f9ircd8yr18x6zyv0nr-python3.14-django-allauth-65.20.0 \
  /nix/store/5dqyxzk34cn6r22zvczvf9ji8612l5aj-python3.14-django-structlog-10.1.0 \
  /nix/store/kp1dwb11jj3x88nxn72mvjla582q4vcd-python3.13-django-allauth-65.20.0-dist \
  /nix/store/wnw13p7dhaixr86wa1sifmmlnrhvi7nd-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/r7j7582kwx5c7ssc8qsb6mc9s1a5l28c-python3.14-drf-spectacular-0.30.0 \
  /nix/store/id41d4czkl9n2s6z653l6bnyqcpqzm6s-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/0r9samcr02himqxxqlvxvg24371j32a1-python3.13-django-allauth-65.20.0 \
  /nix/store/48ps2li0cph8nf6r3cqi6jfxa7w68qgf-paperless-ngx-3.3.2-dist \
  /nix/store/3d3p0dnvsk9mm5xgxgwjvkhz7dplin7i-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/0ma39ix5f06fzzn3j2imnl5id9whx85g-python3.13-drf-spectacular-0.30.0 \
  /nix/store/xjnmfsifrx1f8r28lzm2vnjmvkvylhqq-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/zm97jd67dwbnbfs9qcxx7yyk9kxg9n1d-python3.14-django-allauth-65.20.0-dist \
  /nix/store/sf44lsq4fjqz7rz3yjfxazbyzwny08bh-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/2dhpayl7siq13sr7hz9i68h2wcvgrlg2-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/194ixbrsy31ddr6l14bjy7b2gwwcmm4w-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/r541njgaw2rikwrpqy96kvmqhfzxm504-python3.14-drf-standardized-errors-0.16.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- froide
- froide-govplan
- mailman-web (mailmanPackages.web)
- tandoor-recipes

  :white_check_mark: 53 packages built:

- authentik
- inventree
- lasuite-drive
- lasuite-docs
- lasuite-meet
- mailmanPackages.hyperkitty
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
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-config-backup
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
- weblate
- paperless-ngx

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- froide
- froide-govplan
- inventree
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- tandoor-recipes

  :white_check_mark: 51 packages built:

- authentik
- lasuite-drive
- lasuite-docs
- lasuite-meet
- mailmanPackages.postorius
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-bgp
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
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-facts
- pdfding
- netboxPlugins.netbox-qrcode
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
- weblate
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- froide-govplan
- tandoor-recipes

  :white_check_mark: 12 packages built:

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
