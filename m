From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.saxonche: 13.1.0 -> 13.1.1
Date: Fri, 30 Oct 2026 07:40:59 +0000
Message-ID: <580750.c6517559275@nixpkgs.nixlore.dev>
In-Reply-To: <580750@nixpkgs.nixlore.dev>
References: <580750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580750#issuecomment-6517559275
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580750`
Commit: [`f5d2c411c61a8afd07f67e1e4bfbdb8782af0567`](https://github.com/NixOS/nixpkgs/commit/f5d2c411c61a8afd07f67e1e4bfbdb8782af0567) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5d2c411c61a8afd07f67e1e4bfbdb8782af0567..pull/580750/head))
Merge: [`1c3d4a542aa2e7d64170c1237f2dcee5d7dd41f6`](https://github.com/NixOS/nixpkgs/commit/1c3d4a542aa2e7d64170c1237f2dcee5d7dd41f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006931547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hi5yl9m8s15x5pvmnyxccrdzla195rvv-python3.14-docling-slim-2.118.0-dist \
  /nix/store/gj0qisb18xq0skmr1fl3vkypj77m1s5j-python3.14-docling-core-2.90.0 \
  /nix/store/axw8l5bhg3l25p0239329gikwlwdsffb-python3.13-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/liv31fc7168s1nhmch430qnl8kgb7av1-python3.13-docling-parse-7.8.1-dist \
  /nix/store/w3jfawjbijprd3c6qqn0hj7lig176lff-python3.13-docling-core-2.90.0-dist \
  /nix/store/gngdvxx0ljpk7ym722wjb0f95a5j5p7x-python3.13-saxonche-13.1.1 \
  /nix/store/sqpyyday1rihgfg73dry58x8rbv1w9fl-python3.13-docling-core-2.90.0 \
  /nix/store/23l9h6bbbjf3119fpgj0d5fqv920pbgs-python3.13-llama-index-readers-docling-0.4.2-dist \
  /nix/store/i4gmb5zr9vynbhykgdb5qp4jzkn9nj0x-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/nr60ikhg8x0dv1gdkj6xksclk772crmh-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/5l982y4adkz579s7zzzv7jqb5rnzjniz-python3.13-docling-jobkit-3.2.0-dist \
  /nix/store/xvwr3i946131dv0pimpdfs8ival82ck0-python3.14-docling-serve-1.29.0-dist \
  /nix/store/qk1fypf0b228iv96kck4azms83cs2rca-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/j1yyf00h606gmm2ygis0c9m2c4vgbxn1-python3.13-llama-index-readers-docling-0.4.2 \
  /nix/store/s9bflvyy291zcjwkxi8rhih8p6mjmc89-python3.13-doclang-0.7.3 \
  /nix/store/wm8iszb46z0lgg783fkr7ak5s61wbcp7-python3.14-docling-parse-7.8.1-dist \
  /nix/store/2isj2hv7hn3z9vk2gnabkzzb0l55lxnk-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/yglb6dq1j432zmzl90cl6z9lshrp56bd-python3.13-docling-mcp-3.3.0 \
  /nix/store/10zj4dmkzfpcy6r7ry5m70by0vdjjmz4-python3.14-llama-index-readers-docling-0.4.2-dist \
  /nix/store/0shvpivk0fxfb51yl40cfa5i98zd3r8k-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/nawp1nm8m6r3x9rrk0g125mkmgwivm2h-python3.14-docling-2.118.0-dist \
  /nix/store/8l7xl5p3q6jmsqs4cmc7rc63ggw70ibm-python3.14-paperless-ngx-erechnung-0.1.3 \
  /nix/store/i95147k31l456g0bgvc51s61pqjg9y7b-python3.13-docling-slim-2.118.0-dist \
  /nix/store/wn10n95h9xvyfhdnqa6d10d2zi0yv148-python3.14-docling-serve-1.29.0 \
  /nix/store/7r1s29a06qpczsv75v4y7rnnv712jhx2-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/sf4kg35bl9ni79rqxbvwjbl5cx1i8f3c-python3.13-docling-jobkit-3.2.0 \
  /nix/store/z8qi35knzmz09q48jzv76jfiljnggwdm-python3.14-docling-jobkit-3.2.0-dist \
  /nix/store/bj27r703v9nk21kcpml195aqmx2q5gi7-python3.14-docling-core-2.90.0-dist \
  /nix/store/ycb0adgfh715c357fs9igdi3rha9hbav-python3.14-docling-2.118.0-dist \
  /nix/store/9kj1ck5wf5kbih5jqiaxii9bbp9v52fs-python3.14-doclang-0.7.3-dist \
  /nix/store/z1ymyxmnfrmi5gnv0vc2ydw2y9dwdxid-python3.13-docling-serve-1.29.0-dist \
  /nix/store/kjin4jz0azryas3dmfpfzhaj0vx1qzs8-python3.14-docling-jobkit-3.2.0 \
  /nix/store/ydbv59vg7gzgalzbf77j5n1spkw7an3s-python3.13-doclang-0.7.3-dist \
  /nix/store/3sxpdaihnd945l6yn2blm72pjp5kcz6y-python3.13-saxonche-13.1.1-dist \
  /nix/store/0c8s8h3m5sq688wz25n62l9sp63dc25d-python3.13-paperless-ngx-erechnung-0.1.3 \
  /nix/store/q4zkdkdrlvvg8gmqmj2x97slpb4armzs-python3.14-saxonche-13.1.1-dist \
  /nix/store/f4c1qvg4fqbf9d446jwn673navc277ld-python3.14-docling-serve-1.29.0-dist \
  /nix/store/4pk2r50jwxd4b5nr63lyj3xlibld0hh1-python3.13-docling-2.118.0 \
  /nix/store/j1b5c7lsxr49svpcm6d6awy4kxc8s7r1-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/dkkl31k9gc3s66az246n4x13mx3553sc-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/mlq7r5q4gqfgfxj2pkfpsplizza4z8g3-python3.13-docling-mcp-3.3.0-dist \
  /nix/store/rnhzfnkibfvjid4mw76zlqfyqia5nv30-python3.14-docling-mcp-3.3.0-dist \
  /nix/store/g486asjmlm97zm4akzi0p6n2zkjpzr66-python3.14-docling-2.118.0 \
  /nix/store/v170a2n2pr3sbwssp484ngh4j6kv4qwd-python3.14-docling-mcp-3.3.0 \
  /nix/store/hx4b14c04g478lfx6zicsvbry6g81fax-python3.13-docling-parse-7.8.1 \
  /nix/store/lrnqw0md2g3256q1ys53ahkzc857ndvi-python3.13-docling-slim-2.118.0 \
  /nix/store/k4s60zdrakzkcdnnn9lhzy8jgvdkm9cm-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/m5yxp67kp81zqs1arjbyhcszp3msv8k9-python3.14-docling-parse-7.8.1 \
  /nix/store/382xhakyl098yz64zwwx14wc3flk3b2d-python3.14-docling-2.118.0 \
  /nix/store/fi2xy3lln8jpg2naykg3dq5wlp8sk9x2-python3.14-saxonche-13.1.1 \
  /nix/store/0j0s0mcv73pd7s0n54ax5nbk80hfh4hq-python3.13-docling-serve-1.29.0 \
  /nix/store/nzwf1ax6ks124cz6rs4bw5xfm9w1fn1q-python3.13-docling-ibm-models-3.14.0-dist \
  /nix/store/n2hfc2jk294pzkfjwn9n39b5fvf7ymlh-python3.14-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/lm57gcz8ckj1287719m2pad211afpwvf-python3.14-docling-slim-2.118.0 \
  /nix/store/zgizzpgh08c4303kahjwhlr5ar99pssc-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/0hn15slz89nw5k119jy650v4ppq2dqqw-python3.14-llama-index-readers-docling-0.4.2 \
  /nix/store/zqi1il53hdw7gy4mv99qkb7gnkz69vq9-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/1hyinh298888h1xwkhr5bmwc6ss93byn-python3.14-docling-serve-1.29.0 \
  /nix/store/p0w8kmjxjv3jan83gm4hnp8ka12lbaxn-python3.14-doclang-0.7.3 \
  /nix/store/lnxj1a02dl7gvg1nx1y7hd0af7brhn31-python3.13-docling-2.118.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vf3nw5b0rxlkqi68vc58pv5xp97zq5m-python3.14-docling-core-2.90.0-dist \
  /nix/store/7ji0sv4qwm6cz326r1z6q8icy8v53xh0-python3.14-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/r2c0xxv873f9glhk5d8jpmbqzjjkrwgh-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/w4qq0dp89lq2kp02474d6nsqyab7c33p-python3.14-docling-serve-1.29.0-dist \
  /nix/store/c406zh63f1sxf89ksfrv9fgwf79bck1n-python3.13-doclang-0.7.3-dist \
  /nix/store/5frnvzd6nws7lanl790bgamw1jqk9jsh-python3.14-docling-slim-2.118.0-dist \
  /nix/store/4yzfxfng1axivwvkzfn5mcc7s5s57a71-python3.13-docling-jobkit-3.2.0 \
  /nix/store/8xyjpkl058pcdbp3kf7spgaf19938gbc-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/i7ln2fn440wccpnsn1m7akqlsnm8vlbl-python3.14-llama-index-readers-docling-0.4.2 \
  /nix/store/yr2f76hj87kqiaxb7dqnvm1r1gdkbkr6-python3.14-paperless-ngx-erechnung-0.1.3 \
  /nix/store/d79d1m3mjnq32d6ijw1y00k1wd4y1my3-python3.14-docling-2.118.0-dist \
  /nix/store/mmfb95kw46fv5gg606ilcd6yw3qissax-python3.14-docling-jobkit-3.2.0 \
  /nix/store/qv9jdc7wa5pv65cpxvf94y7p6fvy5zpn-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/9nzsp1lk5l56bhamiz539126gj7s16dv-python3.13-llama-index-readers-docling-0.4.2-dist \
  /nix/store/ph7wssk03afq45q48y21jpv014024kqm-python3.13-saxonche-13.1.1-dist \
  /nix/store/5i7q88rqy3vsqcwxgq3sqn7gdnpf2s8k-python3.13-docling-serve-1.29.0-dist \
  /nix/store/vy6v8lnjkasbp2rq99lkirqsypl994a1-python3.13-docling-2.118.0 \
  /nix/store/p3l4hxwgfbn6ypdm7smxzdlv7h76wqi9-python3.14-doclang-0.7.3-dist \
  /nix/store/cxxaz39a0m1vvi76lakjq6461gk7cs02-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/4aq5ipfs37081327ncchsa48iksxa2md-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/csqyirvgk24a8a1igmmq16vr4s3v4wid-python3.14-docling-jobkit-3.2.0-dist \
  /nix/store/21g143hqm45j3r27fxh2x76zsgvh41bq-python3.13-paperless-ngx-erechnung-0.1.3 \
  /nix/store/6kw6w18qc480h3f12f8gsvgcyr3nbavl-python3.14-docling-2.118.0-dist \
  /nix/store/r6vzhzbs01l4qgwvdsydm888vz3s5a7g-python3.14-docling-core-2.90.0 \
  /nix/store/ls48bq9a3zxz57pkj61jpjjxy0mjjwvg-python3.14-docling-parse-7.8.1 \
  /nix/store/wx52815ql8mnsjn1f1jlx5vihxdpkvb5-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/jbbj2wajc11ac2ix4q5xcaw1g9hmifm5-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/ccgdngcs1zqwjd7lvk9i07039kpxvfwy-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/gh1519fn4pfl57q2chpwqhljrqysni16-python3.13-doclang-0.7.3 \
  /nix/store/4i74yybljs5frgmkfdwzb3826c8nrycf-python3.13-docling-core-2.90.0-dist \
  /nix/store/fkdgpfg3ppn0ax8pbbvgppa6jnrz5bsg-python3.13-docling-core-2.90.0 \
  /nix/store/y4hcfj4dj710s2bpflhjgi0zjlyc1xha-python3.14-saxonche-13.1.1-dist \
  /nix/store/bcjprif83zr0yqvvl8imq2cqqdsl00r8-python3.13-saxonche-13.1.1 \
  /nix/store/2k62447g074lfjbn0m7g9q2aixajagc9-python3.13-docling-parse-7.8.1-dist \
  /nix/store/nza2xp8565apc5w104vbfmcq8y6j8wfs-python3.14-docling-parse-7.8.1-dist \
  /nix/store/bs604wazmc05hyml11m04cs90yh4abnk-python3.14-docling-serve-1.29.0-dist \
  /nix/store/2rc3s29m0sa2npwhvw22ngyjkz69vg4x-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/jr1fgcs6ilwjahnjxj772xbj8ic9k29b-python3.13-docling-2.118.0-dist \
  /nix/store/g3j0lbq923crnhrdkh126gn58zc183i8-python3.13-docling-mcp-3.3.0-dist \
  /nix/store/zm56b6zk3wj0msxihs4kc049qcc6jlw3-python3.13-llama-index-readers-docling-0.4.2 \
  /nix/store/r3ly1hr04pxnqsm92rlsrzym9ypy8kgg-python3.13-docling-mcp-3.3.0 \
  /nix/store/niisq3sajhidafkswlapwgk3d51f68v3-python3.13-docling-slim-2.118.0 \
  /nix/store/k0bfyamvjhbgpwyvqz1j2racqw7mks21-python3.14-docling-mcp-3.3.0-dist \
  /nix/store/rrv3429vlzqiyjsx0y4li35mgl3rk93k-python3.14-docling-serve-1.29.0 \
  /nix/store/s3n639qj9f774dd0lwxahkxpm8jq5207-python3.14-llama-index-readers-docling-0.4.2-dist \
  /nix/store/3ii2wd9ppfviqkfa21fh63k6msf48302-python3.14-docling-slim-2.118.0 \
  /nix/store/3kcdxl323589a91cc87pcvjpkiw60pbg-python3.14-saxonche-13.1.1 \
  /nix/store/5clsvj5n6v68d1c862c6xg78yv288a71-python3.14-docling-2.118.0 \
  /nix/store/b9jbmc0kp9z5xzc2dxpvq9niws9g4zm5-python3.13-docling-serve-1.29.0 \
  /nix/store/hj1ch9v9jl9aq9lfm5cdgaf10kykl3g2-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/z8kj9mqn4bz5aimcmxisqy94v6qs8cpr-python3.14-doclang-0.7.3 \
  /nix/store/3n84rhfwnckirhxlajycwvaf07mg4y4q-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/vkb1jwx46divsqmlcbm565zcvp1czcx7-python3.13-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/70kb8x2bdfkq8d5zf51yx8xrbv18h3jx-python3.14-docling-2.118.0 \
  /nix/store/52bgzav2m0d525y90k7nqicpf6gzg0v1-python3.13-docling-slim-2.118.0-dist \
  /nix/store/0q0c2iy7x5sxv2nw1ic8xv7ah64c5y8h-python3.14-docling-serve-1.29.0 \
  /nix/store/gzfgqwwg98kschhsbnid85wrm8vp3sw4-python3.14-docling-mcp-3.3.0 \
  /nix/store/8mdd0mcw2s8mmdca46dy9sc8rk7zplzp-python3.13-docling-jobkit-3.2.0-dist \
  /nix/store/1vaph6vqfxs29s5iggmydm1yn0qaiaz6-python3.13-docling-parse-7.8.1 \
  /nix/store/g07rcasl20br3c84afj40kg6avgipfjy-python3.13-docling-ibm-models-3.14.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zvd12nmsl13hm3lbsh4ynajw9ypysqp-python3.14-docling-mcp-3.3.0 \
  /nix/store/v6q2jvcyjbv52v7p13qqi750gmkppd5f-python3.14-docling-parse-7.8.1 \
  /nix/store/9i64rp3rsvn5r0kp1cqdrdmfchyd2pap-python3.13-docling-parse-7.8.1 \
  /nix/store/2l4szm6jw4z1ifpdnadqrqgyhczgh8s5-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/hx6srm6l79cp9srckh7rvirivg1qlbvl-python3.14-doclang-0.7.3 \
  /nix/store/9blzl3x4s1h7lxk8vfm5g2a2azlp1qv8-python3.13-docling-slim-2.118.0 \
  /nix/store/765a89g3fqwfr6fxlwji3gfalcb2nyh7-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/c9gcnlwq480k203inja2qzgiir7cxhaf-python3.13-docling-core-2.90.0 \
  /nix/store/nsq9vf449n87jjlls2v21g2mdy9lvf24-python3.14-docling-core-2.90.0-dist \
  /nix/store/v3ndnc6f301szvzp8nzk053hhhhbl48i-python3.13-docling-slim-2.118.0-dist \
  /nix/store/qvjdd64af4innpihlb0h0mrsyaqc9q87-python3.13-doclang-0.7.3-dist \
  /nix/store/rfg8km31nhpmq4giprfnzw1pyqqybk4s-python3.13-paperless-ngx-erechnung-0.1.3 \
  /nix/store/ppw0kqd512g4jkv08s91778skm9lvfj8-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/9yrjx2rdwwalaniv5jf34wfbq91cbk5s-python3.14-docling-slim-2.118.0-dist \
  /nix/store/9vlddflc7lmymimp9sljxkhra2g00nap-python3.13-doclang-0.7.3 \
  /nix/store/v6mw6x05xfjcfsqqsgjf9sgq0p23iw44-python3.14-saxonche-13.1.1-dist \
  /nix/store/yijdkm1rs62jpln2az0bhrdg1hy8rwr3-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/blxgigmw4h49v5w828sj9fwx5gbd1333-python3.13-saxonche-13.1.1-dist \
  /nix/store/g974ghjv8ynfw2ylvkxffq3bi7rvpjl2-python3.13-docling-core-2.90.0-dist \
  /nix/store/431lcjj9cv9ilsrjxhkv6r6wkixzkfjh-python3.13-saxonche-13.1.1 \
  /nix/store/m51qzpp7n5pl1w8yjm4w53864n97vhzh-python3.14-paperless-ngx-erechnung-0.1.3 \
  /nix/store/cg8ff7zn3lw96g6p5w4b1sgd7x7g3j82-python3.14-docling-jobkit-3.2.0-dist \
  /nix/store/rbgmnm9bcan9kghqjd1sff8fhqhk4sfh-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/azwkkg4c9vfrg9mg1fp2vfpv060qqnkr-python3.13-docling-mcp-3.3.0 \
  /nix/store/kh2waczi0kfq6jlwjxv271kb6f6z10dp-python3.14-docling-parse-7.8.1-dist \
  /nix/store/75ymr7xv6rrq5lmdzspfakklfmj2kwr5-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/1cgy4j0xln26jpj0f7wxdmmmp586ar2b-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/ajy6g2h9s4q82hax438gkjywj7apj94c-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/jyyv95csvn271jmqi4q23dj0lzk1gc7c-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/xiifh8b1jas9hs81gwmk888avjpk5pwb-python3.13-docling-parse-7.8.1-dist \
  /nix/store/kzj9x6w1dw55qs812mygfjh14cp0cj3m-python3.14-docling-mcp-3.3.0-dist \
  /nix/store/2wa7097ql6sxgf9ami5gx22x8pirzazh-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/6rkyhxqy9n503nv6lxqhbhixlnwqj36n-python3.13-docling-ibm-models-3.14.0-dist \
  /nix/store/r1a19fycj239zpnmswklk27l0qnl8wma-python3.14-saxonche-13.1.1 \
  /nix/store/d9hicm1rmzdhfg3j86xhmn6djh4nfndc-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/pv2jxrbx9d7b235g5r65wy426jxb0d62-python3.13-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/d5v9k5iyfnhx3dykk0r4m4mrwyl0hc54-python3.14-docling-slim-2.118.0 \
  /nix/store/r8i7pflpaiazkqsx50kzqkmn4hyj0d3v-python3.14-docling-core-2.90.0 \
  /nix/store/mjsrnzb3hpximi297n3pwly27483qyg3-python3.14-paperless-ngx-erechnung-0.1.3-dist \
  /nix/store/lkj8l9w4ipgg0xg7xq7c3flyxnnyzz33-python3.13-docling-jobkit-3.2.0-dist \
  /nix/store/5qppmbqk25k1yp32pphk228byg8jk83p-python3.13-docling-mcp-3.3.0-dist \
  /nix/store/hsh271rixdi1lydl57y6khr52acw664d-python3.13-docling-jobkit-3.2.0 \
  /nix/store/dfirvrxbdqismj51h8ih9r8m1mgn6pcd-python3.14-docling-jobkit-3.2.0 \
  /nix/store/1fdhhmckbm7y55zh805hj1rckn9i1szm-python3.14-doclang-0.7.3-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- typ2docx

  :white_check_mark: 30 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.doclang
- docling
- python313Packages.docling
- python313Packages.docling-ibm-models
- docling-serve
- python313Packages.docling-core
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python313Packages.paperless-ngx-erechnung
- python313Packages.saxonche
- python314Packages.deepsearch-toolkit
- python314Packages.doclang
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python314Packages.paperless-ngx-erechnung
- python314Packages.saxonche
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling

---
### `aarch64-linux`

  :x: 1 package failed to build:

- typ2docx

  :white_check_mark: 30 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.doclang
- python313Packages.docling
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- docling
- docling-serve
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python313Packages.paperless-ngx-erechnung
- python313Packages.saxonche
- python314Packages.deepsearch-toolkit
- python314Packages.doclang
- python314Packages.docling
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-docling
- python314Packages.paperless-ngx-erechnung
- python314Packages.saxonche
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- docling
- python313Packages.docling
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.llama-index-readers-docling
- typ2docx

  :white_check_mark: 22 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.doclang
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.llama-index-node-parser-docling
- python313Packages.paperless-ngx-erechnung
- python313Packages.saxonche
- python314Packages.deepsearch-toolkit
- python314Packages.doclang
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.llama-index-node-parser-docling
- python314Packages.paperless-ngx-erechnung
- python314Packages.saxonche
