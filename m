From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-rest-knox: 5.1.0 -> 6.0.0
Date: Mon, 16 Nov 2026 23:22:49 +0000
Message-ID: <589005.c6932412604@nixpkgs.nixlore.dev>
In-Reply-To: <589005@nixpkgs.nixlore.dev>
References: <589005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589005#issuecomment-6932412604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589005`
Commit: [`dd0348c4c6cbb41911a2829eb6cf0cf3f2ce4692`](https://github.com/NixOS/nixpkgs/commit/dd0348c4c6cbb41911a2829eb6cf0cf3f2ce4692) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd0348c4c6cbb41911a2829eb6cf0cf3f2ce4692..pull/589005/head))
Merge: [`1643a94f9425ee4bb699dc9f00e84f615290e25e`](https://github.com/NixOS/nixpkgs/commit/1643a94f9425ee4bb699dc9f00e84f615290e25e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43970363408/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8isg6zrni5csfhi61dp33k537q89qrd-paperless-ngx-3.4.2-dist \
  /nix/store/35filq28bdj5jx7qgqyx0h69pr5qap4l-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/l4hbf0ya8d4cwkmk1icv5y3fjiaf07mm-inventree-1.7.2 \
  /nix/store/58rn6fkhdfhjm112nzn1l4h1mj5j63qx-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/7nkhwcijd45jynfq3hamn01rkr0yfhd4-python3.14-netbox-fms-0.5.1 \
  /nix/store/1kw5vy1mdapn9x27inlqdi8xiybg3vpy-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/x9328a9mp2xxj2a0kipgrkn5p70k45wr-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/gw28va0s38v42j58ck2kydq1xriq3zlw-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/kn7jarqbj30xxkrk677fczpkndpjppc7-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/fhj25nrvw3nlw9mz4ld1cgrlhgp65r8x-lasuite-meet-1.36.3-dist \
  /nix/store/9dgr6vmj2kz2adbw8qacls8v7l13nm32-python3.14-netbox-security-1.6.9 \
  /nix/store/jmjp0ffh2npwvhxzdlpvpimch7r318rf-python3.14-netbox-sqids-0.3.0 \
  /nix/store/3csbr5cy4rp9kd9ici5f2x5x613qnpkx-python3.14-netbox-secrets-3.1.2 \
  /nix/store/crsfbp7apkhwqayl7dqj0kmz4y30i5fn-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/n5318f41s761bfjk0fbppkwiqxw0r7p3-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/rvwa421yxb6hc4jm1p2gw774fm90yjpi-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/f8z23mn9qjz2rv3gqvw7qbyrgdwxpc6i-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/rcs7s6pc2cnk5lbyii39zr5znxa5z6i7-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/r48391mhw3z6kmshvjsk6wld03vzd2b9-python3.14-drf-spectacular-0.30.0 \
  /nix/store/400vybppr9ibfldpqlsqla5fv5fcbjqs-lasuite-drive-0.19.0 \
  /nix/store/dj1havnlwjr0jby7j5pgc6iahwa5vviq-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/n0lcb97znhn2facam1xxwxwy913xl1r1-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/l5bsvafnq3jyvd50plvlil3dlfm9j7hl-python3.13-drf-spectacular-0.30.0 \
  /nix/store/lp9ip225aw2rjvx9bk5h9hv8maibyy3z-pretalx-2026.2.1-dist \
  /nix/store/w8qrv02jipd2im293jgmvz0f9d7gkirg-python3.13-django-rest-knox-5.1.1 \
  /nix/store/wb3glc8ahdmwfpvn0hmn9v7b4wvpvv6h-python3.14-netbox-lists-4.0.4 \
  /nix/store/h8wikzq7a806959r0mabilbpry2zcwdq-python3.14-netbox-contract-2.6.0 \
  /nix/store/fpdrc32ll3s075f06vrc9hky0rrbnab1-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/yspjllvpsqk1iv1qiprlls6hh59avgnm-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/fc9q09dq4a1dsq3nssn93w0vc0gx61ax-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/n1fp0bi58bpabnhrxbsiq2ri3kr0cbd1-pretalx-2026.2.1 \
  /nix/store/s1nvbz6ms12hy30dks5w69yx58f3a5bf-python3.14-netbox-facts-0.1.1 \
  /nix/store/nwhh88zys5bsc81xxr2y1nc0bbxygx2l-python3.14-netbox-bgp-0.20.2 \
  /nix/store/rmg3f508c55bpnz651zdirhmc4y8a9jb-python3.14-netbox-attachments-12.0.0 \
  /nix/store/8lnx5vls95imhcj4r23kzzfmdb5z9bas-python3.14-django-rest-knox-5.1.1-dist \
  /nix/store/snx99vc9fq82pyhhv2gaqf2g43baisxv-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/mf6fabjyglajvgzf1i7ypzck1pwa5wjd-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/k7apv9z4n7lld8q5m0ghswnr59d9m68l-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/zh8xdsvxxw81z53c9w4vq7zz71w3x8y1-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/563fbaa4nvl41dn6ck57vg0r5qn86sws-weblate-2026.9.1-static \
  /nix/store/vvm2wkflw18xm5jyjs3avz5vgw540q6q-python3.13-django-rest-knox-5.1.1-dist \
  /nix/store/bn015h4jmjh9iyynf4g9hs02bjhy1lj4-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/vhb0njrwrxa427xcc4n86g2jzy64lacw-lasuite-docs-6.0.4-dist \
  /nix/store/4n7c10d527ppdxffh1yvvwb1w3xyf6x1-python3.14-netbox-documents-0.8.5 \
  /nix/store/l6466c8f0a9w56xzjk10yx32crhc704q-python3.14-django-rest-knox-5.1.1 \
  /nix/store/80agkxnj9nwrmspqzh9ix8kv3rrw412j-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/5zw36mr6izq3ilrmlrw8m6h91j7nwfk1-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/qgszvbjdkrj5xj265kwqapym7zy84y5a-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/h7pvlwkdg4fywk16y31acnwdb2jb23f2-weblate-2026.9.1-dist \
  /nix/store/z2h01bb54363151i0rf48phqjzzrgxpg-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/lmc410lvhrkplbs56i65lqjvdbkvkbcy-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/bqk3lc9a0dzr5lb5ygr67l2zmz7myzvm-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/4fvwp35i1ly4v56fkdwgszaqfig2fmgm-python3.14-netbox-routing-0.5.1 \
  /nix/store/kpgsaid9wj3dyzqgp9v2d4yfjjcqi5c0-python3.14-netbox-wdm-0.3.0 \
  /nix/store/y7c93wjdkynf2ik3k1miwj6inq71hayf-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/30474rw0g48lr8xggsr773xrp19y09di-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/wxpm5im3865y7nxfdza9vqkdpc3im2kb-pretalx-2026.2.1-static \
  /nix/store/wgggp5wwkss761n6mlgj8sm0jrprr0wg-peering-manager-1.10.4 \
  /nix/store/8i6dgm8m2s03js8syl94a75q55sipf2f-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/5yrcdraycm4lbm7zxq92asri4znylx51-weblate-2026.9.1 \
  /nix/store/bf29vprrxndar8bxxzp2f47qd3jvrzqk-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/f19n0wzz0dk72l35zi7dpk815c7wpimh-python3.14-netbox-inventory-2.7.1 \
  /nix/store/5dj97azgp1d0l3qp3qqzhcmz64inps17-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/p685mbds1fnwz48q5516rr71mgl0xygw-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/jby6v83f04750653qzv8f1bvhfw3wa8c-python3.14-netbox-notices-1.4.0 \
  /nix/store/hajd4k80g4grzsv3r7kpq7l29qb9yg0w-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/17f85r95wv31da4ym7y82gqcwaf66cc7-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/pqrs2l8pj2xajf211wmjjgy02jkld304-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/v8g5z2qlqzsxri3my2ba3166xl3rbqw0-inventree-1.7.2-dist \
  /nix/store/0hviy8h7yirzzimhl2ps90np1lm7m9kn-paperless-ngx-3.4.2 \
  /nix/store/5jk5l3jai9p41ma9z6qypd84iwgaliad-lasuite-drive-0.19.0-dist \
  /nix/store/x9rldg1x1kqb7rx0v6n7f234852ffdyk-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/9k2hcijf6ajkxhiy8g4q4n0rr4s2qw99-netbox-4.7.3 \
  /nix/store/7kgx4cv8a1pxds6h5sfc8k9pdjx2xpcz-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/6ry58d8abm19vilpyc7nii58g1rcdjr3-lasuite-docs-6.0.4 \
  /nix/store/cwsg1y2j5m01x26fsw6cfq2q3nwq3lr4-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/hfkrp7vn7d4kprkb59xv3d5kaxcnm6c6-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/m9xrhikn2a20h5dirw2b7b96c47c1hrw-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/hvs6173wg9ycn20267sh51zyd8l0dncl-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/fbncadz4ai754pylpwd35bjhpq130rbp-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/02pf1qfi39in6v6f3y7rqwppa4yb6wz8-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/dr6ai0jrhld7qa8awzk25318lp5hvpv7-lasuite-meet-1.36.3 \
  /nix/store/s5yd3qw803yscdvfi8hbzwndg5c08xr3-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/x8lc6g7ljvf7bx7xlfv0fl5p1nzcnj3k-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/f4dhavw9lhj2r0f3iyvcahmybz0kq5q7-authentik-2026.5.6 \
  /nix/store/g3zb7mrmhm2acvza7s7081nvzg3vv5zg-python3.14-netbox-security-1.6.9-dist \
  /nix/store/xmdlvbdzmpcykiyaif43zl5j5zl554yf-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/ir8fwkc6lhwgrx946prhjqf30knpgd2k-python3.14-netbox-data-flows-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1bjghnjchm7mvlxc4p1rc9ngampfmli-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/lbc820dv979aa5rflis9yv52dhy1k7z3-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/6cwrgcfs8fl2mwrjwr698v60as604rf1-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/ps8pks9mis5bv59b4ky22zvsaffyp2x1-python3.14-netbox-sqids-0.3.0 \
  /nix/store/wrddk4yhhz23hcywzz2r3rqq5rnnfzah-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/zxrwpkr2zf9mi80i9xvdvxqg9vcgbwj9-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/8dxw9ddknnay8l8niwg5c1svghjbfbl6-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/c4x72llb3fsaah6n0hxwl02761i9srf6-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/hdgvav0k3607n9285s2b4zk9xl8s85vb-lasuite-drive-0.19.0 \
  /nix/store/k8kafsxd203msjsq82g0d4a69zdgamvp-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/scll4bzyjc95mjxajxsl59xy2wyh87r5-python3.13-drf-spectacular-0.30.0 \
  /nix/store/fw2fvx5xxpi2jfhsj65irll7gdzkgf91-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/h8jqfn4v35vajh49rk1x5dl072wq7h38-python3.14-netbox-bgp-0.20.2 \
  /nix/store/bbx6haf1nxga4hnjywnrrkcdf116fw1y-lasuite-meet-1.36.3-dist \
  /nix/store/idgfg41jx9b9wp2q1zmn9ng3dxzf7fil-python3.14-netbox-security-1.6.9 \
  /nix/store/c9sh4bc6h7s0r0q9rp18az2jk8sqzig3-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/j5ymjh43mq0568xn8yd8mg2hrpvz6w36-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/crw65vz0c53lr2ciav7mlraxjb745x3w-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/n61i4v19rpzql4dx501sk1slyxrp0dwv-weblate-2026.9.1 \
  /nix/store/grwdz72px9psbq0afr3n7mdfbbxkbgqg-authentik-2026.5.6 \
  /nix/store/j2i4kj67632djzmikp9mzia7zjnhzxnr-lasuite-docs-6.0.4 \
  /nix/store/fira5y5kyci322dgwk6q9978hl6mpnl2-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/i3vgwvwmxl9vm0r02idmi25pz9kv6fy7-python3.14-netbox-attachments-12.0.0 \
  /nix/store/4dazv1yqzn41707nsl8kmhm5vq8zvvni-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/qlpffg79y7pjr80vyafl9wd6db5xii1h-python3.14-drf-spectacular-0.30.0 \
  /nix/store/1sk4kg9lszb9ndd1phm40mm320dvavl1-python3.13-django-rest-knox-5.1.1 \
  /nix/store/fw9zqiml5hkgxg2rxvqlgzav6j6hm1bd-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/5vkf1s2aga11v9qhjq0yqb1xr81b1bpd-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/3w1cl32r83f0bsms974mzn54sy2iq7v8-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/i7lhla3zmfwjdqxcx8364jaj1asc94kl-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/i6q99mj3dkymqq2j6ywi3x0l97cg7nqz-python3.14-netbox-facts-0.1.1 \
  /nix/store/6cb9vc8fxyc9jl54jsd7n1i4qjl4l760-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/yy1bs8rxb92v177wr8anhf9al9qp26qv-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/8pg3fjzbj9mhlwv6ybyhwqj6a1dv92x3-lasuite-docs-6.0.4-dist \
  /nix/store/pk42x7s8lyv5qfv7n66jwljrh0h6kfx0-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/s501yk2vrsi94g9djv7xaif4xfz5bg8w-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/vpd2g3c8zcwdiqf4y0skjs02wpv5vbgx-lasuite-drive-0.19.0-dist \
  /nix/store/s4j5ljh68ghcjl88ppcpkl4hsasmsh51-python3.14-netbox-inventory-2.7.1 \
  /nix/store/par467fx37v688hfvwbj0m2qaxad751i-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/vmxbbpp4c91i8z6mm25i7dcf53yz1mh1-pretalx-2026.2.1-static \
  /nix/store/fdy0jlqag0y8xi28ac78cvk958whf70r-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/c4h07b0bwlbqgrvv3pd0yzd23afgx891-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/anb23zaylrbnkm2051lpg4nifkx7x7cx-weblate-2026.9.1-static \
  /nix/store/w40hn4hwiz8rrg64j12vm6cmp3nx405f-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/xmz8xpca760q4hxfzzaffzbmn1mbxdn3-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/nr9wk1hl6c122cfb0qvkwgcc8l5vap2z-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/yl52343n39v6md9whpiffj1l4qzf00y3-pretalx-2026.2.1-dist \
  /nix/store/0dikxvvll486pd2j8fqpl6cxzhggx9r9-weblate-2026.9.1-dist \
  /nix/store/wzpfymk7im83sqhllm24g3yc4zazfvfc-python3.14-netbox-wdm-0.3.0 \
  /nix/store/fa27lgbv6apa52f0dbyf5nfdyg5nyxic-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/kiyrhjk5b9gyw9cg2fk8kzfb3nwbww3s-paperless-ngx-3.4.2-dist \
  /nix/store/gp95a7z4myxz7gcwmjix63dvbmbjp236-inventree-1.7.2-dist \
  /nix/store/7na7hacbmm06cwlg90d7jzp3g6vxmasd-python3.14-netbox-routing-0.5.1 \
  /nix/store/krg7i97cqmq356m970g0k0sc341ch0pg-python3.14-django-rest-knox-5.1.1 \
  /nix/store/k408bbzijshbin8s69rck4blmvkprhba-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/4l9imgyprbm89pvcz088248710akkmqg-python3.13-django-rest-knox-5.1.1-dist \
  /nix/store/fqnnj2f68zkm62c2fmavkl09xkn7mc5m-peering-manager-1.10.4 \
  /nix/store/immyg6gawzg26fw0nxzpn6fl6q6gp1wi-lasuite-meet-1.36.3 \
  /nix/store/k5j4iyskl1xqfyz4i5yfhg8kczmkfj5p-inventree-1.7.2 \
  /nix/store/9xf4ji1pprcgbhz0r4i9in68kjar942n-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/cy00098av0f80kwgvkjmvmc8rgajbnam-pretalx-2026.2.1 \
  /nix/store/rvilxpqi8gya0pmi8m0kqpg5hk8igyzj-netbox-4.7.3 \
  /nix/store/pq3w8r99g0jwsps4712dc3d48vdhy1vx-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/9br383r38l7j0riri5996d46mgyzdnbg-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/yirf8f2jrnaxd4adilzr3sx1h2zskiqi-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/pl2ay2c3msidpqkp704ypa138i6z5p8h-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/hyk6108pcgmyikvsmfxga6cxhya44759-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/rijzl7nxsbavcvm7kvmmpp6dfr06rdsi-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/x8vpfi6r0jdz62yh8cj86yy62sgss59x-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/gl8d07pxfccn0xkghiplw17mxr819699-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/iwsg1cnlgp0lwxqh57smnpcdnjdpj31d-python3.14-netbox-lists-4.0.4 \
  /nix/store/zl46dzn85m7pwfjjczfd8vjfn077iiav-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/dbby75am8v9bk0gfyiqw1jajh6vdqb23-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/b06fxms83va44syc3hd8y98xnrip9v1k-python3.14-netbox-secrets-3.1.2 \
  /nix/store/lk10hppmzbhkfqgzr750za1dn8248p8b-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/i5d504cqqzfkxblkjlkn9dgna8b2qkjf-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/6ykrxsd2vm58xcccv69x4m1vyhcycl52-python3.14-netbox-documents-0.8.5 \
  /nix/store/28zy3sbhbj4ah3y7kaqgfldgc82g26x8-python3.14-netbox-contract-2.6.0 \
  /nix/store/bsbb0qy1a1mk9wwicng3v7vpbhcbc04i-python3.14-netbox-fms-0.5.1 \
  /nix/store/2p8lgad8h8byg84s0vd9arg1sfj5wwgc-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/fw45gr4c2s6is8k5s26vcbb3pr5frl8j-python3.14-netbox-security-1.6.9-dist \
  /nix/store/zwq8swjl884l0lw8r7c33n5nllbpkx71-python3.14-netbox-notices-1.4.0 \
  /nix/store/26d4fq2njdgg5wns7xcvyb0k2w7dhc60-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/n6g9d6mydlwqvsif8gs7fi30rzgc2nin-paperless-ngx-3.4.2 \
  /nix/store/0p248dml2nlgls346prbaxg4l489mjk7-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/ddvwwy6x6svnms5cc73nygdk0khdqm9q-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/m0yyakkma438l82fvgkyjj98nm7n6j60-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/1czfk5an8q0y0rxvv8q5qy9b51j8bcy8-python3.14-django-rest-knox-5.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2jqvwsgll9a4kqar779alpygv6jgk5l-paperless-ngx-3.4.2 \
  /nix/store/w4i8cwbdipjk815yyf2dfflrndmgkgcl-python3.13-django-rest-knox-5.1.1 \
  /nix/store/h7bizahp6jzjvbvil14r137638475znk-python3.13-django-rest-knox-5.1.1-dist \
  /nix/store/kiq1h6qb7f977qx5dj1353zlqn7qnyw2-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/y9nkszb05ijg21i8sspaiqdn0z8s8b8r-python3.14-django-rest-knox-5.1.1-dist \
  /nix/store/3piai2xaf1qva5xd60hrjyw899ys7ls6-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/svgbx0dz4alybxn8378dma9vfvc6s3hm-python3.14-drf-spectacular-0.30.0 \
  /nix/store/z4prm5ngh3cy6lwk6whspb3zzi182qki-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/h50s89jl8msdkfc289gxpraqnhczyvk1-python3.14-django-rest-knox-5.1.1 \
  /nix/store/5p656fkfkffinp57l95cgkw2i97pwmgk-paperless-ngx-3.4.2-dist \
  /nix/store/pq09c2iqk8dcb3zy9kfhm1r18wv57214-python3.13-drf-spectacular-0.30.0 \
  /nix/store/ihan09bv184lhq2hgzissih0xkp97f29-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/iw4mp4c1vhijmg0bdshirvlmj82368jf-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/b0r8alxbna0d6prr9vj78ich76knim38-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/icmfwgisj73r7mac1h66nrj2lg6l4s7w-python3.14-drf-standardized-errors-0.16.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 45 packages built:

- authentik
- lasuite-drive
- inventree
- lasuite-docs
- lasuite-meet
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-bgp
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
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- pretalx
- peering-manager
- python313Packages.django-rest-knox
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.django-rest-knox
- weblate
- tandoor-recipes
- paperless-ngx

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 45 packages built:

- authentik
- inventree
- lasuite-drive
- lasuite-docs
- lasuite-meet
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-config-backup
- peering-manager
- pretalx
- python313Packages.django-rest-knox
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.django-rest-knox
- tandoor-recipes
- paperless-ngx
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 8 packages built:

- paperless-ngx
- python313Packages.django-rest-knox
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.django-rest-knox
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
