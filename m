From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 13.35.0 -> 14.0.1
Date: Tue, 03 Nov 2026 05:06:23 +0000
Message-ID: <581929.c6595939390@nixpkgs.nixlore.dev>
In-Reply-To: <581929@nixpkgs.nixlore.dev>
References: <581929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581929#issuecomment-6595939390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581929`
Commit: [`a3640aefa037d6aaccf9aa05ff58387d19e54c3f`](https://github.com/NixOS/nixpkgs/commit/a3640aefa037d6aaccf9aa05ff58387d19e54c3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3640aefa037d6aaccf9aa05ff58387d19e54c3f..pull/581929/head))
Merge: [`a796d5bb229701f28bef430afd72f93ddf0af4f2`](https://github.com/NixOS/nixpkgs/commit/a796d5bb229701f28bef430afd72f93ddf0af4f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580841753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xagm38kzyxgkq5j8if5wg3qglra1r448-homeassistant-test-motionblinds_ble-2026.10.4 \
  /nix/store/4w1rvpibyn4wlcfjjvxssdshqnf8b2y4-homeassistant-test-kegtron-2026.10.4 \
  /nix/store/iwqkhc3sk412mxfr824jx71m3sv12f1x-homeassistant-test-shelly-2026.10.4 \
  /nix/store/rs8009cmabyh2bb1cb8kqf73c7bz9bas-python3.13-aioshelly-14.0.1 \
  /nix/store/izqna1wf1qi8k57my4rm5pi1hqypv9dr-homeassistant-test-iron_os-2026.10.4 \
  /nix/store/h6nkmz7ks1d6iv5sabz9dk3qn8m8rkg7-homeassistant-test-lamarzocco-2026.10.4 \
  /nix/store/66bdj64i1cki6596x325bm61vqn5dvgf-homeassistant-test-snooz-2026.10.4 \
  /nix/store/1wcr1byk0y2xa71gmhy66p3bn8jikjys-homeassistant-test-opendisplay-2026.10.4 \
  /nix/store/hgwi2mwix4pjg3cag4a2ldbmhq1zcg01-homeassistant-test-dormakaba_dkey-2026.10.4 \
  /nix/store/n9x1wb0fr7wqy6a2x521ihlza7n8i4kl-homeassistant-test-thermobeacon-2026.10.4 \
  /nix/store/bw2a9lfyv9dw0lacw48v6njmk04amj3z-homeassistant-test-yalexs_ble-2026.10.4 \
  /nix/store/787f8xis27s5s0m1lracq1yjsav7sxif-homeassistant-test-melnor-2026.10.4 \
  /nix/store/b34lj2j0k0qw3q1dfg50zycxb9zlh616-homeassistant-test-bluetooth_adapters-2026.10.4 \
  /nix/store/65j95mbl8yxhzdcbcbacd9px7p4gmlp6-homeassistant-test-switchbot-2026.10.4 \
  /nix/store/ygl8r24pvn4fkx6xi7s6qjwdnz7ncf32-homeassistant-test-husqvarna_automower_ble-2026.10.4 \
  /nix/store/h700yyn1vsbkc8x9rwm2pxismd8akxyk-homeassistant-test-private_ble_device-2026.10.4 \
  /nix/store/2d9ciiic6ga8fn29i2iwa1c7sm45wb5j-homeassistant-test-eufylife_ble-2026.10.4 \
  /nix/store/nzbkcnk94wv1g07y0hip8l4k5fdhwx1n-homeassistant-test-airthings_ble-2026.10.4 \
  /nix/store/wnnk6x8v0waikk81dh948934pbsh960s-python3.13-aioshelly-14.0.1-dist \
  /nix/store/sfp9dvj7kvs6rrh1v1kqcv4ix9knzggi-homeassistant-test-iseo_argo_ble-2026.10.4 \
  /nix/store/0zj76bxdpjkh2cy8m4lb4h7f6xwwdy73-homeassistant-test-bthome-2026.10.4 \
  /nix/store/jv2dpb0xnn8cqvswn795gyr6456y14is-homeassistant-test-bluetooth-2026.10.4 \
  /nix/store/a5y17w0w4pa1z485mrbs4l0mjv82chma-homeassistant-test-improv_ble-2026.10.4 \
  /nix/store/izf9xhjrbzrsn0r6hqyh3rak4dh2pv1a-homeassistant-test-ibeacon-2026.10.4 \
  /nix/store/gxsdl72bcn1kfsnv4p76pc6y3srngarj-homeassistant-test-sensirion_ble-2026.10.4 \
  /nix/store/27pw9jxmry6wlnz72cf9j2r678cw2iyp-homeassistant-test-kulersky-2026.10.4 \
  /nix/store/gc7rq0g6r7pz94s6dgclbh6smx0lp3v4-homeassistant-test-led_ble-2026.10.4 \
  /nix/store/2g88pbvr89s18h38zjjl0p176ppafk77-homeassistant-test-avea-2026.10.4 \
  /nix/store/nl9r81dc9vwhqp4y9n4dk0zfm0kl4f5v-homeassistant-test-victron_ble-2026.10.4 \
  /nix/store/ysj3ravhqbci14sbkv7v1ka257maay18-homeassistant-test-sensorpro-2026.10.4 \
  /nix/store/d9w01qmc8p2sb72rp6rlsnidlp152662-homeassistant-test-hue_ble-2026.10.4 \
  /nix/store/byw8p5ybpm5la8hqik295wp9pl8acz6j-homeassistant-test-moat-2026.10.4 \
  /nix/store/mprp7pdazzv4h04m1g82bk938vmsnl5w-homeassistant-test-leaone-2026.10.4 \
  /nix/store/5a6d84xhhm50j8jlxl1kizwbcn2yqgx5-homeassistant-test-thermopro-2026.10.4 \
  /nix/store/dz9008fcdqhnxjimx2k4gkcydlk7zgzd-homeassistant-test-acaia-2026.10.4 \
  /nix/store/fzgsr5di743svgcs05j93lh2p8digz0x-homeassistant-test-aranet-2026.10.4 \
  /nix/store/3rq5bch5cz29cqk9x3bwf759bccb1583-homeassistant-test-idasen_desk-2026.10.4 \
  /nix/store/rfcczwa71s3mladhzasgfg18jvp319lk-homeassistant-test-besen-2026.10.4 \
  /nix/store/8sbpx56candj4jnij5lc5276yrrcz8nx-homeassistant-test-bluemaestro-2026.10.4 \
  /nix/store/plkw43hyyjn6j570r1xgki2cg8420gr5-homeassistant-test-govee_ble-2026.10.4 \
  /nix/store/cxcj88zlsm2kmcw8jr7i8lq9fa9nriqs-homeassistant-test-fjaraskupan-2026.10.4 \
  /nix/store/2r71c7jsyn43803brmm079p0ghjqy6gs-homeassistant-test-rapt_ble-2026.10.4 \
  /nix/store/y4j6zv3kvz2n3avrzy3742xc3qmmrbsy-homeassistant-test-homekit_controller-2026.10.4 \
  /nix/store/gml7ch9c83d6z94sgs1zv27h6j5yry67-python3.14-aioshelly-14.0.1 \
  /nix/store/hcq5wr50qhrpynfw3sarmjhc884jr3xb-homeassistant-test-probe_plus-2026.10.4 \
  /nix/store/pj6kh67ak8qkzpjgs2wgc73r1p64q8dc-homeassistant-test-ld2410_ble-2026.10.4 \
  /nix/store/v3i8wcbzzbvkb73qrvpp24lj73r3hxzn-homeassistant-test-xiaomi_ble-2026.10.4 \
  /nix/store/fd43y04gi8vxg0y30yzsd6gkfvi3azkz-homeassistant-test-qingping-2026.10.4 \
  /nix/store/2085gpz188pl5d9x78igd6dp49bdcy7r-homeassistant-test-inkbird-2026.10.4 \
  /nix/store/21c650lm41d8ymbpwf0sc75y0zkfrfmp-homeassistant-test-gardena_bluetooth-2026.10.4 \
  /nix/store/v628v6a13pd6inva4vilj6r68jq1ci3r-homeassistant-test-specialized_turbo-2026.10.4 \
  /nix/store/vy510zkg84glvmxikh8wga16jr5ncm61-homeassistant-test-ruuvitag_ble-2026.10.4 \
  /nix/store/8l3m3j8904qq6cnkfs4rdh788qfnpr3m-homeassistant-test-bluetooth_le_tracker-2026.10.4 \
  /nix/store/80bnkq39gzbgmi9y2q5l2jf3ygyjgvf9-homeassistant-test-chef_iq-2026.10.4 \
  /nix/store/by00kwv7picigpnlyq8c4nbzr24f6ypc-homeassistant-test-keymitt_ble-2026.10.4 \
  /nix/store/5hsf9i31d2mlscl4j4hi2yj15gb09191-homeassistant-test-tilt_ble-2026.10.4 \
  /nix/store/jva0grdkh7ydk3j90ns7b7gnbbk08frd-homeassistant-test-oralb-2026.10.4 \
  /nix/store/cp5gdg7vw491v7gc8dxq6krfdsv5h8nd-homeassistant-test-mopeka-2026.10.4 \
  /nix/store/pf1iq62j6zyb5b2rwhvc8nw44gd1bfda-homeassistant-test-casper_glow-2026.10.4 \
  /nix/store/fczw475000l86izhb1m9hjjzwzb57w05-homeassistant-test-zeroconf-2026.10.4 \
  /nix/store/i0467vyl17ffqygmb9rv4y76arqmzr3q-homeassistant-test-eq3btsmart-2026.10.4 \
  /nix/store/y9ipb0yqrgxm5zyifikq8dcxkzzlm9gk-homeassistant-test-medcom_ble-2026.10.4 \
  /nix/store/9v5c6csjar7x20rs596zrvhwcm7zxazc-python3.14-aioshelly-14.0.1-dist \
  /nix/store/0f2zxd2cwalczlc7x35hvcjnr3c4s841-homeassistant-test-sensorpush-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbjw8p21dykdfaz418g1yzw2w7rh2ggb-homeassistant-test-bluetooth-2026.10.4 \
  /nix/store/af4hm9hvjz0ahypp6nyg2cdv8b63zw3r-homeassistant-test-airthings_ble-2026.10.4 \
  /nix/store/vgpwjyfnms7a457wnpyc0xa1khqlyqzq-homeassistant-test-moat-2026.10.4 \
  /nix/store/rw8fmm8xlg4q7l7vf5cjqg2lcxiji9js-homeassistant-test-victron_ble-2026.10.4 \
  /nix/store/fjl8y2ckq1x7whyx65f42lld8if5wm5h-homeassistant-test-sensorpush-2026.10.4 \
  /nix/store/avpywr7v7f97p9yw9qryxnzhlpxsa6wb-homeassistant-test-yalexs_ble-2026.10.4 \
  /nix/store/3wyvrvpkqgyq6wb5xrnhh3xj0cpapjbf-homeassistant-test-idasen_desk-2026.10.4 \
  /nix/store/vz66g1sbq0qqb6415w81xj9ymjjv53cs-homeassistant-test-eufylife_ble-2026.10.4 \
  /nix/store/3bigkz0215vn5wk62y8vjdsyjjyavv1q-homeassistant-test-avea-2026.10.4 \
  /nix/store/cy39flj1m3q8c3a0smmhhlzf8skq7qn8-homeassistant-test-rapt_ble-2026.10.4 \
  /nix/store/fb37lsgh1439nhq0bsmyg584vb5i42y0-homeassistant-test-mopeka-2026.10.4 \
  /nix/store/m9nzm65xi2z4l2hvfxhzgps0l40b4ygm-homeassistant-test-aranet-2026.10.4 \
  /nix/store/02m0cxk7lyn57v5if0scv0k1sc8yd63b-homeassistant-test-govee_ble-2026.10.4 \
  /nix/store/az30fdnnvv7djxx1m7csih3qcpqw237c-homeassistant-test-ibeacon-2026.10.4 \
  /nix/store/a6c85xh949r07ywxa5lhcn2miifyc8l2-homeassistant-test-casper_glow-2026.10.4 \
  /nix/store/swn46ryflayp75vcmqhaw42w86zcxdbm-python3.14-aioshelly-14.0.1 \
  /nix/store/0r7b5zsmk2m50hlrn3y87zhg5kilfirc-homeassistant-test-bluetooth_adapters-2026.10.4 \
  /nix/store/blwam9y0q9zn6l04j72vjp25n1w4i55d-homeassistant-test-bthome-2026.10.4 \
  /nix/store/f1mi1kbbm68cdrhjzhcl3gmqm0kkib59-homeassistant-test-sensorpro-2026.10.4 \
  /nix/store/ciacwn3cmkpnfncnyj5krdmdxrq8n2ic-homeassistant-test-leaone-2026.10.4 \
  /nix/store/y3i930yz5m8qd24swzssi11p5qs708vy-homeassistant-test-keymitt_ble-2026.10.4 \
  /nix/store/0xwy0nf7gjyc308ak1nka2vr4ffpwpz8-homeassistant-test-zeroconf-2026.10.4 \
  /nix/store/kxgn2di93qshphnxpgg0bm40apfqa9hm-homeassistant-test-eq3btsmart-2026.10.4 \
  /nix/store/q7wqx3mci2p2dxpa1wdawhyvvdcgsygy-homeassistant-test-motionblinds_ble-2026.10.4 \
  /nix/store/s73953qfi402bcs3r9d9mpzfiaii4v37-homeassistant-test-chef_iq-2026.10.4 \
  /nix/store/srf2swv3308l0bvv4h34i8xfwk78mnxq-homeassistant-test-thermopro-2026.10.4 \
  /nix/store/a7s3qavflcp5lqc3gkx76wmzllyx1znf-homeassistant-test-dormakaba_dkey-2026.10.4 \
  /nix/store/zjnksvgy0gxcdrik0n6shrk8f33zfdp5-python3.13-aioshelly-14.0.1 \
  /nix/store/pc2h799mbyf916ay2527c5h7ncpsnq91-homeassistant-test-snooz-2026.10.4 \
  /nix/store/6imdl41y6xpysq9n8vw7laswwri77gx6-homeassistant-test-homekit_controller-2026.10.4 \
  /nix/store/302zjmwywip1p0rs49c0bcmdx4pzh6j6-homeassistant-test-specialized_turbo-2026.10.4 \
  /nix/store/6nsafggi63iv5dj6mq79411md5qz9qbj-homeassistant-test-improv_ble-2026.10.4 \
  /nix/store/7wrsfhlxjmnmv382f0iim2yil03w603x-homeassistant-test-kulersky-2026.10.4 \
  /nix/store/ykf6i4bphp06529w4bh7b65rsm52fphq-homeassistant-test-switchbot-2026.10.4 \
  /nix/store/6ssdiz5qmi9vbmnf3rxf1cfr7kqjsakm-homeassistant-test-sensirion_ble-2026.10.4 \
  /nix/store/92mh84g83w0bg106ndf2sg37av4rz3sp-homeassistant-test-bluemaestro-2026.10.4 \
  /nix/store/3h43z7zl38a76c7b4nzjcdjkwwa6f5d7-homeassistant-test-qingping-2026.10.4 \
  /nix/store/xz1wcwdzwnb0gvjss0wkhx468a1nvpcd-homeassistant-test-opendisplay-2026.10.4 \
  /nix/store/g0fin72vk8is5yqc00qdq3h2dk4sjpcz-homeassistant-test-probe_plus-2026.10.4 \
  /nix/store/w25zsm09i5lsja3f1a1s6yhg6nrlg2w5-python3.14-aioshelly-14.0.1-dist \
  /nix/store/6j9x2x7p8yx8cag1iigliqhi361v6vcf-homeassistant-test-ld2410_ble-2026.10.4 \
  /nix/store/c3b6wfmz9f4p2yjiprbpdg9l5grxykm8-homeassistant-test-tilt_ble-2026.10.4 \
  /nix/store/2k6fs3ijzp8hk3jlx4hlasy722185jbm-homeassistant-test-melnor-2026.10.4 \
  /nix/store/6k3lkmin80j9j772pqgd19v1y8bkh1lq-homeassistant-test-husqvarna_automower_ble-2026.10.4 \
  /nix/store/jx9fdc5hygk2c9h44jacnjimf2i3b8ph-homeassistant-test-gardena_bluetooth-2026.10.4 \
  /nix/store/2vzf62qwgr4g2jm9mdwg7bxcpy32w06g-homeassistant-test-besen-2026.10.4 \
  /nix/store/ic815a1fbaly1nv2jhdsq09m66y4mc4h-homeassistant-test-hue_ble-2026.10.4 \
  /nix/store/vhi98jxxrdlxmwp440v7r38rvcbxswg5-homeassistant-test-shelly-2026.10.4 \
  /nix/store/fk6fnpq3kigh3xqcm56i6hgz7039f386-homeassistant-test-iseo_argo_ble-2026.10.4 \
  /nix/store/r7gzdmwxaycjr76lz2w12885kai70h31-homeassistant-test-bluetooth_le_tracker-2026.10.4 \
  /nix/store/1clrpp6jmfgvsi7mnx9wn06nq270i6wq-homeassistant-test-kegtron-2026.10.4 \
  /nix/store/c3k4sim6clgg4k4vv99xwhsyvd9zffky-homeassistant-test-private_ble_device-2026.10.4 \
  /nix/store/032xji2ajps58cg3jnz3wq2k3im1d1ai-homeassistant-test-inkbird-2026.10.4 \
  /nix/store/i26x1jad7awbmi6ar6pgk93yw352gvbd-homeassistant-test-iron_os-2026.10.4 \
  /nix/store/7gjkhmyzn7b197vqmsamg3f48503libh-homeassistant-test-lamarzocco-2026.10.4 \
  /nix/store/ih7wphjp4dcw55nwxxay49w7pchkr3z3-homeassistant-test-ruuvitag_ble-2026.10.4 \
  /nix/store/pjhcdqjy1n2sg6fpmj04lzy1m9cgwi4q-homeassistant-test-fjaraskupan-2026.10.4 \
  /nix/store/xqr0gmdyb0h7adnhpfxcxlcm7i6waxzf-python3.13-aioshelly-14.0.1-dist \
  /nix/store/n1akc7zvcfr2i9h70x80p8cc4p26gk7b-homeassistant-test-thermobeacon-2026.10.4 \
  /nix/store/lplk2iyby1y2smcbpji2svfm6qqcc6am-homeassistant-test-led_ble-2026.10.4 \
  /nix/store/0f7d9zrwlw2zhz36z8m41h34r8fzmk6b-homeassistant-test-oralb-2026.10.4 \
  /nix/store/9jb2aw1kivflby7i2765mykvk23wk4q0-homeassistant-test-acaia-2026.10.4 \
  /nix/store/fn5vrj1hasz48528ymanbd76ydlk79y6-homeassistant-test-xiaomi_ble-2026.10.4 \
  /nix/store/xlklqa6s7ql949v6gq224jrrf6ncvsd5-homeassistant-test-medcom_ble-2026.10.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 62 packages built:

- python313Packages.aioshelly
- python314Packages.aioshelly
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.avea
- tests.home-assistant-components.besen
- tests.home-assistant-components.acaia
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.aranet
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.bthome
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.leaone
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.moat
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.oralb
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.shelly
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.snooz

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 62 packages built:

- python314Packages.aioshelly
- python313Packages.aioshelly
- tests.home-assistant-components.aranet
- tests.home-assistant-components.avea
- tests.home-assistant-components.besen
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.bthome
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.acaia
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.oralb
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.moat
- tests.home-assistant-components.shelly
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.snooz
