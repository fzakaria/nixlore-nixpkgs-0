From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ninja: 1.7.1 -> 1.7.3
Date: Fri, 06 Nov 2026 04:42:02 +0000
Message-ID: <583278.c6677088901@nixpkgs.nixlore.dev>
In-Reply-To: <583278@nixpkgs.nixlore.dev>
References: <583278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583278#issuecomment-6677088901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583278`
Commit: [`977a7742084016ca008d3d884ce28dcfd803ccfa`](https://github.com/NixOS/nixpkgs/commit/977a7742084016ca008d3d884ce28dcfd803ccfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/977a7742084016ca008d3d884ce28dcfd803ccfa..pull/583278/head))
Merge: [`a8d1f4445fa5a5f788fd0b59f33defc4c545b6e1`](https://github.com/NixOS/nixpkgs/commit/a8d1f4445fa5a5f788fd0b59f33defc4c545b6e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42152352968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44x0wsxnpp9j2rlh02qvd3bcnswp1h3f-paperless-ngx-3.3.4-dist \
  /nix/store/0qwlc884hkngbxfivj1qr4172rv2zsx1-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/hqg249qiw1hdfgknrqf9mb52sp8bgsk9-python3.14-django-ninja-1.7.3-dist \
  /nix/store/y3v1x60klr55f5m8xgg5gr6zgd2vrni4-python3.13-django-allauth-65.21.1 \
  /nix/store/h251zi8nvs2zmnjgbgldlx2b4p9sl7vr-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/dbi11m34d8w2gy194763c6bjpz7cn713-python3.14-netbox-fms-0.5.1 \
  /nix/store/hx0b5yg2zrsffjl7bbv321pjyc28knjh-python3.14-django-oauth-toolkit-3.4.1 \
  /nix/store/y0ga4lx0rlcd9r2ydhxz3w9vn5ifxam4-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/2l94gjvdnw5hzb08b2ymwyd2gigfg9na-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/5sjqkh5s81aw3zdv6jbmlyb7c49006pi-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/61s95y1yc0yrn5bkbk4s6sj086zg6501-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/bfgw7xi8xhgpnsr4r3b6ryzw98fv4w0x-lasuite-meet-1.36.3-dist \
  /nix/store/n6wlkh56s3cnpnxnl5wlxnjfg0iamy3a-python3.14-netbox-security-1.6.9 \
  /nix/store/32q668zmv08ivbl1jzhlz0lyyg9jb5ap-python3.14-netbox-sqids-0.3.0 \
  /nix/store/nps4yxcqr3q1wxcq8kds2fybwf5lc1sg-python3.14-netbox-secrets-3.1.2 \
  /nix/store/rz7sfr3n09fbd937c48cn4qvlnfi88g4-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/1jnpynskh2x5l51bc565kyisfndwqnxb-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/0v842x9q3bhfpl5wfmqcxir5dh3d7bsn-python3.14-postorius-1.3.13-dist \
  /nix/store/7v7rp886nfz5c9f6c3abx7kdzsm0gkl9-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/yyixw6mlazshiirkqx225ym79xdr41xz-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/2v743gcxxkbcdv1mf82qy19wgrb7rv10-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/j8721b4grblxm8a9awq272y3i9kcyipc-python3.14-drf-spectacular-0.30.0 \
  /nix/store/ivhr7m2rhg6gccdi1pajwmrhfvgx4x5y-python3.14-postorius-1.3.13 \
  /nix/store/k4002j28w9g81wkijyqh8fsgxzpmb8fl-lasuite-drive-0.19.0 \
  /nix/store/k3f82vx29hf9cn9smmr47yy1cw8akqga-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/aihjqz2aabgh0wm0sr3qlbkw224wc3bv-glitchtip-6.2.6 \
  /nix/store/axj04sdijfb4m37slr5aa3zcryar2smc-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/djmwwrvw6aynmh2s7ydi2y2axi55dbaz-python3.13-drf-spectacular-0.30.0 \
  /nix/store/g2167f89q6gyyfchqa4pwk0pmmpgncq9-pretalx-2026.2.1-dist \
  /nix/store/ay1gw7b8yssxxg3nkksv9jh2jw5wb99v-python3.14-netbox-lists-4.0.4 \
  /nix/store/9w7299gvhjx7pf8im9sw38sp33w1wl93-python3.14-netbox-contract-2.6.0 \
  /nix/store/9nas6w6dlynsibvrzg0a98nayy1wmvpd-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/4x0ps1bl4j9m8rmxh3j8c68yg0dhllmy-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/x8cld4mcl6g0l8f12nd7863jd2clf3qi-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/pkynb4kpixj51fks7s9jnkzdxl7ps36s-python3.14-django-structlog-10.1.0-dist \
  /nix/store/j4bkajqj1jv1ij671ns6gfr3mvgzw8rk-python3.14-mailman_web-0.0.9 \
  /nix/store/mhacickh0diw44265mia7lnynhncdcrx-pretalx-2026.2.1 \
  /nix/store/1wp924w62bvj6kzg7xacp3jw0ajk87hm-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/m1yzm8mm064qwz4w0gbwfhdxsqqavwav-python3.14-netbox-facts-0.1.1 \
  /nix/store/jhssl9g0dx1jk2b882d3v5i4yrlhbk5d-python3.14-netbox-bgp-0.20.2 \
  /nix/store/8pg95j2kb6w2f9qv2zmbilqmxqwh60bn-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/327fm24sryknpdg059avlcq3filscdax-python3.14-netbox-attachments-12.0.0 \
  /nix/store/8jfd1p10wpr78gffpnm1w2zgbc747ynz-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/kzc787k858nqc71mqidqzz621gmnxzal-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/qwplw510lsylw1dwj14r4r51bchh8zrx-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/y1rkn91sbwi49kvryhdbs8k0asji5av9-python3.13-django-mailman3-1.3.15 \
  /nix/store/0fw12si149q5gwz77h0g3zgc6j5jr0y9-python3.14-django-ninja-1.7.3 \
  /nix/store/i6xg64xazh5vwdq8ahvchfbi7pmv4lrc-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/ig2y67kkymqhqqmvp1dv2g1hpm1mbrd9-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/swmni1a5qi96i554xkagilp6wfvcwfxd-weblate-2026.9.1-static \
  /nix/store/0jxgfykzbinw1i48wb12m9964l97i5g6-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/49bbgqrvf3r8fjka5fdawpzxv92k6pha-python3.13-django-ninja-1.7.3 \
  /nix/store/71a1mfn9jxxq0ra9ykkr3arv6pmffcmq-lasuite-docs-5.7.0-dist \
  /nix/store/g9afdc40i8a0zsd0z320cm4y2yid6515-python3.14-netbox-documents-0.8.5 \
  /nix/store/l6j9ykvsdl28b4n8clzpf6ckzfvs838c-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/b0md4592cmphgphdrizfacf2c8ya2m76-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/76w2xpqz3lwbwyczwf2ccamsrgbl1lzx-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/y3kxlbrwa03bfg1a3czf6nylwm9wnzy7-weblate-2026.9.1-dist \
  /nix/store/vxlh7c27k6cf8bqddsm6lybjkbvdm7nf-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/dynnhhlmh9srcnhqbsb3dy5vfic82agp-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/qawqzjby7kbs2i0agdg9nlmbdqq5x4y1-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/v88ddkd7i6f1gb1i7iwk6ciwcmsq8g3f-python3.14-netbox-routing-0.5.1 \
  /nix/store/47067kg412bclq09xwdrzd2gad8j77p3-python3.14-netbox-wdm-0.3.0 \
  /nix/store/50jnhdnyl4dk599qf8hmbbqvsvfadica-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/p1s68hyq36hm0v4fv30iimqhpnn7wj16-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/l88ghpj6lg0zi5fycfjwxxd10ynbpzzh-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/zjzjcx7fhivkmiz3m317cqm3yjaj2zml-python3.14-pdfding-1.15.0-dist \
  /nix/store/qyvsa3701lyz9mdza8nyfr9jdj9dpm1l-pretalx-2026.2.1-static \
  /nix/store/bj6vwyfnz2x8x7c3v674vy5c0m4b87i8-peering-manager-1.10.4 \
  /nix/store/nzam4gix5wj586z6vw9fwrkdg7frrzzv-python3.14-django-structlog-10.1.0 \
  /nix/store/544zffndwavf5yippfb7swaa3hv0mndl-python3.14-mailman_web-0.0.9-dist \
  /nix/store/ykkkvnz5riz50ip6pi70ysci9lwdab2k-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/fpjmw399x572an4bm3wzp1nzr324k0x6-weblate-2026.9.1 \
  /nix/store/fzg976c4nwbxv8ml03iwc32vmslwy0xi-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/xf07ffj2kiy4dkrp2aqx1lnhwh9v3jgq-python3.13-django-oauth-toolkit-3.4.1 \
  /nix/store/42pxfw7677qwrp2zyfzk6iir147jnkvn-python3.13-django-allauth-65.21.1-dist \
  /nix/store/7k5lc62s788vzg48y5g0iw33gwqwc02m-python3.13-django-structlog-10.1.0 \
  /nix/store/wisj00h1ik1zpb2nxccycmbl7kgi2axs-python3.14-netbox-inventory-2.7.1 \
  /nix/store/d0ywihlw3m6k3193v0qj8ag7951paikr-python3.14-django-allauth-65.21.1 \
  /nix/store/a3wjq7gnma5cqh73wpmm3x09b2pfga34-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/r7yaikspshyzgxdzc8van9v1wxh6d8w7-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/i9x3c31ggh4v1nhl2bgfl1rgshdzvfcd-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/62m6scxn583z4yhk6k977f8cbv3qw8za-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/r4zd40ygirdh3ihz09nhmrmyy29zk6js-python3.14-netbox-notices-1.4.0 \
  /nix/store/ykn9m0cysda3d9si96i2a14b9yffn0x0-python3.14-django-allauth-65.21.1-dist \
  /nix/store/azisrp2as86cbpxi1ipkfdv5jpps7gkg-python3.14-hyperkitty-1.3.12 \
  /nix/store/rwcsnmag5vj8nl11x6y1gcdvd44fp1s8-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/9jjrd8zjy3rzasm15van5dnp4qzl682m-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/y5j1ng0hnhbyv0y4abmlhzl1wmmmb2yp-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/giyn8avln4kg0nj7q9r3va5rxxpc0wr8-python3.14-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/bg85rklq03zs82bich2nav5sfimkcrlg-python3.14-django-mailman3-1.3.15 \
  /nix/store/qm04jzc2wl4s12s42bz224nwggxk239d-python3.13-django-ninja-1.7.3-dist \
  /nix/store/d05adxgjakf1y2kzmm9ffi8hr717nvnd-paperless-ngx-3.3.4 \
  /nix/store/6sqayiql0hpfzz99fiaixfvkwx7m9rxk-lasuite-drive-0.19.0-dist \
  /nix/store/2blzhjzfp5i5anbx29yyvi3cgb97fwjs-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/gr9dwjac6x5zxlxqsmn8831np5j0szmb-netbox-4.7.3 \
  /nix/store/pk728y8zs0mgwvvs1q7m5cpw31z76pcv-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/ds2cg6ikj76wxyk2rrvvwy1qz1fp8q55-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/cqq77mjs0xz8ba3jyaigwsaagn7yq47d-lasuite-docs-5.7.0 \
  /nix/store/6rng22vbc9pd0hw296ipgsd9x99lds6l-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/xi6l1bgxbvr0zdlk0464xb7a56xfj76z-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/gh3wa8h12vsdcmc8zr5zpamnzhyswzr8-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/bhqaf6zz8iz17pnavakslkw760vvnkal-python3.14-pdfding-1.15.0 \
  /nix/store/ahspybafplfzd3bjj46wc6ln75a21qfb-python3.14-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/ypy0s2c2kk6al6bgjibg0ghvmahhl3i8-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/raa3bwiz8gnxn7czwp981iqq5nq3yyhc-python3.13-django-structlog-10.1.0-dist \
  /nix/store/rnzhzbf9dw1yv3zqarlgfraqk8cvd75z-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/ajvzj7555x3aqas4rzk296f6s271fw3p-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/lzgx0b129yx2xi7gmkx2l9yc6cz36vcd-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/sb0krkpx8i24d1xlq8izy65q569d1j7x-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/h39hysfq5m2wbkv9vw05dq6azsnkphbp-lasuite-meet-1.36.3 \
  /nix/store/if8ld2c4q302hazls4ay2q13hcsb5xpm-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/7fbzhq0i3vfz93i7ynpzsvb5n2jrkz5m-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/xqrnw127mksw055zbb5fh7sxhk0rnlcz-python3.14-django-oauth-toolkit-3.4.1-dist \
  /nix/store/833w5rn3wjvbj5gr3x7ig05jx8a53279-authentik-2026.5.6 \
  /nix/store/pa2igrs2qrlc5pdmw4j7ka2w731dnlw5-python3.14-netbox-security-1.6.9-dist \
  /nix/store/hfzhjm7incdndjr7r52dag1w1fh766k5-python3.13-django-oauth-toolkit-3.4.1-dist \
  /nix/store/vi11fixcmv23qmbdy2y0g870vn0jz90q-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/9vvpdxl8rakkj02jw3p789m27y3xlyx4-python3.14-netbox-data-flows-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56cia9my3jvd06i02kn0wg8kzsywq8b7-python3.14-hyperkitty-1.3.12 \
  /nix/store/pqa85gxsg3qmknlpvdp8grf5v3cd7m14-lasuite-meet-1.36.3-dist \
  /nix/store/m5ihfyhib5srgn2mm91pwc4zmp52k613-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/pnmflbv8c6qf9882vd74w33hlpqxxs4r-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/igchd8dzm12wkqd15zy3dqcw00f3x7ci-python3.14-postorius-1.3.13-dist \
  /nix/store/drn7mfikmidy3d0c7x0qqfjarnk2q8zf-glitchtip-6.2.6 \
  /nix/store/bdvk7323qkhhyd04li10qpzfhz8v0xb9-python3.14-django-mailman3-1.3.15-dist \
  /nix/store/z1kqp1zc0yv75vg4afbnx58rg41diyph-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/s3cbvjy26ph0gqna0issk1rcbk24inr0-lasuite-docs-5.7.0 \
  /nix/store/3y3isjhgakvlizwrpffy1j4kjvvk41bb-python3.14-netbox-rir-manager-0.4.0-dist \
  /nix/store/pf8abvs3zw4p9iyw3bap4c12fyjsdrvl-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/d4drr0r9scysbsrfwhidgf1wpqwyyklc-python3.14-netbox-lists-4.0.4 \
  /nix/store/ilkk1vmslbd0dwv2gdplmpfgkd86vfmr-python3.13-django-oauth-toolkit-3.4.1-dist \
  /nix/store/sfqr56yhhp5qihd3k5aagjkl65s9z0qa-pretalx-2026.2.1-dist \
  /nix/store/xrz8506qwzgg8i2a7xwzyxkk2ny6i54b-python3.13-django-ninja-1.7.3-dist \
  /nix/store/0mpk7czds5wk2x2nplcj4yag4zqjn7ah-python3.14-netbox-custom-objects-1.0.0-dist \
  /nix/store/89qbqgh08ps7vrb66hck5vmhy3gamjil-python3.14-netbox-custom-objects-1.0.0 \
  /nix/store/0bnaw57079w4j88fp232kbqizhxz12ph-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/iyam87g06brm4bjahqywyk0agchyyfd8-python3.14-netbox-routing-0.5.1 \
  /nix/store/frlql95a2dv1mpcxi6qlf1ca117cvg7b-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/shnxs7jbaxmb0zhfvklgg08j253c2ljk-python3.14-django-oauth-toolkit-3.4.1 \
  /nix/store/58b8hl9agkq3zqq48lqv7lz3qprqbs5n-python3.14-netbox-qrcode-1.0.0 \
  /nix/store/hk5xdgx124kq4wyzjlvhsxc0afq54xn5-authentik-2026.5.6 \
  /nix/store/5vs8mnv5qwn89ahhjqaqih870z7zg73d-python3.13-django-ninja-1.7.3 \
  /nix/store/wdwqdagbb43vlaz1i56agphz45mhas4h-python3.14-netbox-lists-4.0.4-dist \
  /nix/store/carg1azzrz72v26x4byn970y01jbw0vq-python3.13-django-oauth-toolkit-3.4.1 \
  /nix/store/hzgvjp26cv6088yzpmvjnryx5s25sbms-python3.14-netbox-documents-0.8.5-dist \
  /nix/store/lfp57ylj81g3zg8qkd2d1fpawvf8csv2-python3.14-django-structlog-10.1.0 \
  /nix/store/xm1nzl9ryylsbsxlwbp75fn5i9vicyx0-python3.14-netbox-topology-views-5.0.0 \
  /nix/store/l3jxqsl6x9i4iwix5vzmq5drxc239mp5-python3.14-drf-spectacular-0.30.0 \
  /nix/store/59pzxld0nfda2z5s2l83mjlg7qizv2yf-python3.14-netbox-lifecycle-1.1.11 \
  /nix/store/68mkc4akyclpihwrfpdgdq6bjr1w0n6a-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/s5la4wlismmcp0nm24fzl9hr4m08fyi7-python3.14-netbox-plugin-prometheus-sd-2.2.0-dist \
  /nix/store/rg9z07hg9v26vkky2qdm3vhymxb0dj0n-lasuite-docs-5.7.0-dist \
  /nix/store/198cjc2s3ij04yr4is6pndi1nw2wkq8k-weblate-2026.9.1-static \
  /nix/store/9i6lp0jlv07mjmjfvm0nh3896h89yy07-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/i2fcfh8jbnhpy1jc1jqwz79wbavrzxxp-pretalx-2026.2.1-static \
  /nix/store/s1dpwvdas79bz66ir1r6910x2lmyfka3-python3.14-netbox-interface-synchronization-4.5.8 \
  /nix/store/db9j96hbfbiv3847s9nc97rp1148g9h5-python3.14-netbox-qrcode-1.0.0-dist \
  /nix/store/gapl80n7pd9adl9m4ky55svnvmvya9rc-python3.14-django-structlog-10.1.0-dist \
  /nix/store/zvyy0dix2vzxr4pg0cvpj58h4q1w0n43-weblate-2026.9.1-dist \
  /nix/store/xyz995wz44010in6zh1hmihqpjxw5kxa-netbox-4.7.3 \
  /nix/store/78b333wi4q0fy9b6vnz42zh0d98hcmkw-python3.14-pdfding-1.15.0-dist \
  /nix/store/k4fk0xcz9yw0717szk8z7sj74wfhqq07-pretalx-2026.2.1 \
  /nix/store/pvynzgay44yfypl10c7xi90dkknv3c8y-python3.14-netbox-reorder-rack-1.1.5-dist \
  /nix/store/y8habxb5hfwvhiz68flwdca16p8krwcg-python3.14-netbox-fms-0.5.1-dist \
  /nix/store/q2p6rgw8aypdr6crlim2fp4rjzgjh8fc-python3.14-netbox-wdm-0.3.0-dist \
  /nix/store/ff52szdhv5wn478smgnwi7xc4zy4r0ca-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/c6y056x5nqzar43g0la6xwsqv75343xg-python3.13-django-allauth-65.21.1-dist \
  /nix/store/9ba4rkc246ijw4q1j9v9d6ml6rcblghb-python3.14-pdfding-1.15.0 \
  /nix/store/bma2fpk8vhpwgaqxvlmpqxjp7k7y3q30-python3.14-django-ninja-1.7.3-dist \
  /nix/store/rjjsbiq5igxph4ic8c14dipvxy213xw0-python3.14-netbox-reorder-rack-1.1.5 \
  /nix/store/81qr80j0ipmxxq630dydxhqagavbq1g4-python3.14-netbox-sqids-0.3.0 \
  /nix/store/n129m1wlxjsifwxbanc1f6hwwwwlvf75-python3.14-netbox-topology-views-5.0.0-dist \
  /nix/store/qha6plxkmjif3q3saz7sbr645yzky0b3-python3.14-netbox-inventory-2.7.1 \
  /nix/store/s1bg4bma8r232f65j0pxzkdphmdv071j-python3.14-netbox-floorplan-plugin-0.9.2 \
  /nix/store/yza0lr0vycmpyai24mw6nzwl4y9clwa9-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/3567zyn5w8jm3lmfr4fassyrj17kchkh-weblate-2026.9.1 \
  /nix/store/nwqfkrlsfxdg7n1j4a8hgjqmmgkbxvjw-python3.14-netbox-sqids-0.3.0-dist \
  /nix/store/2z3klfglf05fxvvl7r09y04l96bi9ypm-lasuite-meet-1.36.3 \
  /nix/store/7shq2brx13mj4nf2ikfw54wmf2pqypaj-python3.14-netbox-security-1.6.9-dist \
  /nix/store/fw65hm6pa05a0b754hv1y5b6awjfnv9k-python3.14-netbox-fms-0.5.1 \
  /nix/store/yfxh1crr67l496jac4rfw09qd6x2sp4l-python3.14-netbox-documents-0.8.5 \
  /nix/store/b7yfympclaaqrdxqklgia9r7s84fhazz-python3.14-netbox-floorplan-plugin-0.9.2-dist \
  /nix/store/svs2088r4msra7ib84iyx15qqg9ilk1k-python3.14-django-oauth-toolkit-3.4.1-dist \
  /nix/store/ikmr5gi8i4vp0jpd0w5mr48ivlw8af9d-python3.14-netbox-peering-manager-0.4.0 \
  /nix/store/75kn2vqbqkviyh70xrzll9c5jgkrw09w-python3.13-drf-spectacular-0.30.0 \
  /nix/store/6cy0mprjxmsdpadcvz5icnzvi93d6gdg-python3.14-netbox-attachments-12.0.0-dist \
  /nix/store/3l4p13chz3vxfn9984p9v095i2r45qqr-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/rfxgmv3z1ylgbrcd8a2ql5lxmkq64j33-python3.14-netbox-notices-1.4.0 \
  /nix/store/as8zaxcn7z2dhg6g6lr9zwq34ixd709w-python3.14-netbox-wdm-0.3.0 \
  /nix/store/5vyz5l4qyyx6yihfzhvrwzs7jzl9rl7z-python3.14-netbox-contract-2.6.0-dist \
  /nix/store/scx8icpr603g5i8ff8xk2ks32gadzrhs-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/2crywfj37h2sa59461d5yai20b6f1zx1-python3.14-django-allauth-65.21.1-dist \
  /nix/store/a5rsm4sl90ynxiqs0iqqjppbyqiq8j07-python3.14-netbox-inventory-2.7.1-dist \
  /nix/store/rkpi54prdb9gxfln9wkxsyrn1lifd2xw-python3.13-django-structlog-10.1.0 \
  /nix/store/xhibdmd6xvrjrlg3vm71xjfkm0nvy3sa-python3.14-django-mailman3-1.3.15 \
  /nix/store/py9r6rpyhhfyqlddg716ann4fd1a91qj-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/gi2y41w074fyhls965hlas6b900123nr-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/dbk6dlm4dy3mfvhclfca801ib5znl7wr-python3.14-django-allauth-65.21.1 \
  /nix/store/q6hynbb13jvcm49dl0r6y2gk6s96k0jc-python3.14-netbox-peering-manager-0.4.0-dist \
  /nix/store/3qklwffabxj7ws1nniyr01ycz50xzs6p-python3.14-netbox-interface-synchronization-4.5.8-dist \
  /nix/store/0fp299lzhbmmxxpg19kpsbwi4jgrwvra-python3.14-netbox-routing-0.5.1-dist \
  /nix/store/8n40998wv9icz076r6afckxchrdlzwsi-python3.14-netbox-facts-0.1.1 \
  /nix/store/g8wxgzhfk0rr2k8x1vwy47wlcxarf382-python3.13-django-mailman3-1.3.15 \
  /nix/store/is2fhvvphn5w8ycmqb04qv936mwq1h03-python3.14-netbox-rir-manager-0.4.0 \
  /nix/store/k827i33npffvbc18ygfd8vgq5dz9376z-python3.14-netbox-contract-2.6.0 \
  /nix/store/qv7iy902y94dra635nkcxs372wpdzg28-python3.14-netbox-plugin-prometheus-sd-2.2.0 \
  /nix/store/vpn0zj90wl63rhr4g72znjavbmfifh1x-peering-manager-1.10.4 \
  /nix/store/8wqbbbd528rmsk7r2ra89lwxi87bk313-python3.14-netbox-cable-labels-0.1.0-dist \
  /nix/store/pgk72cs36izqs5in40vfwb6y9a9jjxbw-python3.14-netbox-bgp-0.20.2-dist \
  /nix/store/x0s1zf3kk8xx96rfdds78a66lral54zd-lasuite-drive-0.19.0-dist \
  /nix/store/vi9s7ywwky0rqf7xm6rp4is2qfpcgx8s-python3.13-django-allauth-65.21.1 \
  /nix/store/c0m960ypl2w0ff092bv95sd8b4bsgv4p-python3.14-netbox-secrets-3.1.2 \
  /nix/store/5ryjxd1zc9ni76ncccc1jvfmfgk8001h-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/njp5jk7l5r8w4vfv16nkqsfjpng6zh7z-python3.14-mailman_web-0.0.9 \
  /nix/store/r9rq7rbdnrx9mvmrybz3h016gkwphpy2-python3.14-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/gqkn2l0b4q21kbbbag5zn5xv3dd0dqv4-python3.14-mailman_web-0.0.9-dist \
  /nix/store/301n8s9v7vhmdk06n4chiflgnx8c3x01-python3.13-django-mailman3-1.3.15-dist \
  /nix/store/a69n42h63c8d03zgbhydyz6pl15d4p1z-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/1jv7j02blq0j42pqynrl1iirkp93f20n-python3.14-netbox-security-1.6.9 \
  /nix/store/q3v4xg38mhfm27hkp5zh97ys7cg1swq9-lasuite-drive-0.19.0 \
  /nix/store/xmzgs9kgg3h6rariqxn0nj5qs8bhzczg-python3.14-netbox-bgp-0.20.2 \
  /nix/store/lkvqx4j80nvq1slws7v7l3wm0j3k5x4c-python3.14-netbox-lifecycle-1.1.11-dist \
  /nix/store/n7x4l17zy86iyahpgv8cwcsnskn0bkg2-python3.14-postorius-1.3.13 \
  /nix/store/yyc144hd0wscvzszcqnzhnf8vlqnkg9g-python3.14-netbox-data-flows-1.6.0-dist \
  /nix/store/a3c4gx10liv49hq7ywfi9yd3gldxb7h2-python3.14-netbox-cable-labels-0.1.0 \
  /nix/store/6q61x76m1f09hr3bsmz5mv0p0rlhbq88-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/xkzfambn72sj7dcn7qm0n5xfndgiji7c-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/2404kc2xxm1ad31gzlx96vyy5gr268cs-python3.14-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/fbjb3jrghz8bf7i1hma25j4qi0aqsl7x-python3.13-django-structlog-10.1.0-dist \
  /nix/store/xkh6ii0mh9yfvplpchsyfh3hqfprqs6h-python3.14-netbox-secrets-3.1.2-dist \
  /nix/store/3dzgvsvcwnfzc13s3sgsabac007r3fwj-python3.14-netbox-attachments-12.0.0 \
  /nix/store/gmcddwlx6qh089lpwblzvfibi5nr6bw3-python3.14-django-ninja-1.7.3 \
  /nix/store/vwg3jm05j9c71pkzqm0zcm7320chqh7d-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/v4f590qmws0xfci2kpkhw3j27grzd29p-python3.14-netbox-data-flows-1.6.0 \
  /nix/store/q58xpcp9qmdmrzpndi144rgns1ah3j8r-python3.14-hyperkitty-1.3.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hj46c2pi6vnghj1qs2hzjay00x2myad6-python3.13-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/9pricwz35hwfgcm727ppb6sphadpjfi1-python3.14-django-structlog-10.1.0-dist \
  /nix/store/8a0ckskha7sj9i962m47gkgbz7i82xks-python3.14-django-oauth-toolkit-3.4.1 \
  /nix/store/1gwfdd6cj5q0q518p4z23ngl18rd5x81-paperless-ngx-3.3.4 \
  /nix/store/nqh2j1v4f7a3d4xqvj0jz8zlvgvy6fh3-python3.13-dj-rest-auth-7.2.0 \
  /nix/store/c5xfx5g622p6k986hcljs0f6vfczcbn9-python3.13-django-ninja-1.7.3 \
  /nix/store/skxhlfmk588wn7j9g9b2i1nbw2vm70x1-python3.14-drf-standardized-errors-0.16.0 \
  /nix/store/1qq6182sqq2k6c7xnsp18w8bhzfsxbvj-python3.14-pdfding-1.15.0 \
  /nix/store/a5h0jl9sxycs8kw57ddcyxxvcnzzjvr3-python3.13-django-structlog-10.1.0 \
  /nix/store/1jav8yjhblzv2lzxlrp5k1irw3lnj0hq-python3.14-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/ayxm1hkkbxc7qp8z1b9vahdvfkihwk8d-python3.14-django-ninja-cursor-pagination-0.1.0-dist \
  /nix/store/knwnx4f16iwjhlibkr3vyb7k6d1jpv1f-python3.13-django-structlog-10.1.0-dist \
  /nix/store/2m54l8hqbif7ym2fsclyc0mxbzd8da06-python3.13-django-oauth-toolkit-3.4.1-dist \
  /nix/store/s04z3p5k84q7rk2zlzn0df2rydj4qhd6-python3.14-pdfding-1.15.0-dist \
  /nix/store/sb1c8c8svrxbfnbvl6jk2agcq8hghfbf-python3.14-django-allauth-65.21.1 \
  /nix/store/d2rhl5fvj7lf8fdc9pg8gqbjxh09w38w-python3.14-django-structlog-10.1.0 \
  /nix/store/cjs8xhf5ncv1vgx5xc2h1kla9n0n7vjz-python3.13-django-allauth-65.21.1-dist \
  /nix/store/y0ln3jamiz11h03n24292n7xsgvv40bz-python3.14-drf-spectacular-0.30.0-dist \
  /nix/store/grhqx7ryp9kjhbid8hkj0lmgsmrqpm9s-python3.14-drf-spectacular-0.30.0 \
  /nix/store/r8rf1lq2l0z5n1kggbvfll3zxrrlk3d2-python3.13-drf-standardized-errors-0.16.0 \
  /nix/store/q4i14qv9imniy9kmg4mbw9r2whcpapxv-python3.13-django-allauth-65.21.1 \
  /nix/store/3j13pkvy2sgwq0dkarfw77jfb87g1rzm-python3.13-django-ninja-1.7.3-dist \
  /nix/store/7ds8icppwsmgpvcgcnvdh8yc8zly0ndj-paperless-ngx-3.3.4-dist \
  /nix/store/5jnsjhxhpigbg5wsxqzs2jr20yx3qq8w-python3.13-dj-rest-auth-7.2.0-dist \
  /nix/store/4w0zphzwi7wnrglzkkfi47lpj6v1j5fn-python3.13-drf-spectacular-0.30.0 \
  /nix/store/68327mxab2ba7maq9s7fr0b4k4wl7q0i-python3.13-drf-spectacular-0.30.0-dist \
  /nix/store/wkbiv6dg1rlywals3ads0gpg39wzn656-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/lfbsznfzjncw2v9l4bdqajrjr53ib44k-python3.14-django-allauth-65.21.1-dist \
  /nix/store/xd21cjc81fclqsgr7iyaan7xlkzs0pb6-python3.13-django-oauth-toolkit-3.4.1 \
  /nix/store/xzk0m2vdarln2rnk3pyawvljr3gnhaxg-python3.14-dj-rest-auth-7.2.0-dist \
  /nix/store/7fbrp477br6dw7azaamjzzbymzd0ikai-python3.14-django-ninja-1.7.3 \
  /nix/store/jwhq9zmd5afvjaz2zac0vi3zxwm6ij25-python3.13-drf-standardized-errors-0.16.0-dist \
  /nix/store/srfxjd3l6pcdz3h85acylc2kjg14y7ia-python3.14-django-oauth-toolkit-3.4.1-dist \
  /nix/store/1v8jrbbw48k4vnv4rl3mjxwr8fqpg26f-python3.14-dj-rest-auth-7.2.0 \
  /nix/store/ja1gmdixk19g06bv55mp0xriwj98ni4x-python3.13-django-ninja-cursor-pagination-0.1.0 \
  /nix/store/jgriwwy2aq52c94nnqyswwmyn2rdq919-python3.14-drf-standardized-errors-0.16.0-dist \
  /nix/store/vsc15x60l8nczy249x3w3935qqhhkn3p-python3.14-django-ninja-1.7.3-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- froide
- froide-govplan
- inventree

  :white_check_mark: 61 packages built:

- authentik
- glitchtip
- lasuite-meet
- lasuite-drive
- lasuite-docs
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- mailmanPackages.postorius
- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-notices
- pdfding
- peering-manager
- pretalx
- python313Packages.django-allauth
- python313Packages.dj-rest-auth
- python313Packages.django-ninja
- python313Packages.django-mailman3
- python313Packages.django-oauth-toolkit
- python313Packages.django-ninja-cursor-pagination
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-mailman3
- python314Packages.django-ninja
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-oauth-toolkit
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.django-structlog
- tandoor-recipes
- weblate
- paperless-ngx

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- froide-govplan
- froide
- inventree
- paperless-ngx

  :white_check_mark: 60 packages built:

- authentik
- glitchtip
- lasuite-drive
- lasuite-docs
- lasuite-meet
- mailmanPackages.postorius
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- netbox (netbox_4_7)
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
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
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-notices
- pdfding
- peering-manager
- pretalx
- python313Packages.django-allauth
- python313Packages.dj-rest-auth
- python313Packages.django-ninja
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-oauth-toolkit
- python313Packages.django-mailman3
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-mailman3
- python314Packages.django-ninja
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-oauth-toolkit
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python313Packages.django-structlog
- tandoor-recipes
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 19 packages built:

- paperless-ngx
- pdfding
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-ninja
- python313Packages.django-ninja-cursor-pagination
- python313Packages.django-oauth-toolkit
- python313Packages.django-structlog
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-ninja
- python314Packages.django-ninja-cursor-pagination
- python314Packages.django-oauth-toolkit
- python314Packages.django-structlog
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- tandoor-recipes
