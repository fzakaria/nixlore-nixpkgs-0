From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zigpy: 2.4.1 -> 2.5.1
Date: Mon, 30 Nov 2026 00:11:26 +0000
Message-ID: <595181.c7265046590@nixpkgs.nixlore.dev>
In-Reply-To: <595181@nixpkgs.nixlore.dev>
References: <595181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595181#issuecomment-7265046590
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595181`
Commit: [`f5bd26c8657d45414a6325e080e98406cc82e024`](https://github.com/NixOS/nixpkgs/commit/f5bd26c8657d45414a6325e080e98406cc82e024) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5bd26c8657d45414a6325e080e98406cc82e024..pull/595181/head))
Merge: [`caa03319f005c2374fb60181ff628dc23de88f59`](https://github.com/NixOS/nixpkgs/commit/caa03319f005c2374fb60181ff628dc23de88f59)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325488819/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crdia5m1fmq0fsgzkn5925rfnz0hiq30-python3.13-zigpy-znp-1.1.1 \
  /nix/store/s3qnxkj24rn0kp7wjszaz1fywnx4kw2l-homeassistant-test-esphome-2026.11.3 \
  /nix/store/63rnd8kwpzxnmhqlxwrwkyhhcy3lkm6b-python3.14-zigpy-ziggurat-1.2.1-dist \
  /nix/store/nyfv6hr5fs4v40vc7wx73qi98jf7dzrx-zigpy-cli-2.0.0 \
  /nix/store/p4lhdgc1247nx08x6q0hrmahikm17mpc-zigpy-cli-2.0.0-dist \
  /nix/store/mrgnlgkl8s2xk6h7vyixbrfkq4cs92dn-python3.13-zigpy-xbee-0.22.0 \
  /nix/store/dyxghrynvgw1phzjx91fw1s76m556ym6-python3.14-zigpy-xbee-0.22.0 \
  /nix/store/94lkxn6qx999dki90ccg8c91f0spjm5j-homeassistant-test-mqtt-2026.11.3 \
  /nix/store/lbdlnc2w0srh7xj5avwhdv3c426xa4qw-homeassistant-test-music_assistant-2026.11.3 \
  /nix/store/476gfqd8azwkrm8xpd2swwj7p6z4353q-python3.14-zigpy-zigate-0.14.0-dist \
  /nix/store/z6pjgmy1m4dxf8h3chdbm9cbk4f1qh4n-python3.14-zigpy-cc-0.5.2-dist \
  /nix/store/2av1gwhzqb5656da4fq6cga1b8y2dzkz-python3.13-bellows-1.2.1 \
  /nix/store/j0yrfgl2s8pbhscyknfc2nkc65dmv8hn-python3.13-zigpy-2.5.1-dist \
  /nix/store/s6n5bllsqh2cba78xdfn83g3db2r60wd-python3.14-zigpy-znp-1.1.1 \
  /nix/store/7dr9lniyw2xwmanc23cdqhgkl7nsy6fv-python3.14-zigpy-2.5.1 \
  /nix/store/3mv1jpdxm5jqv3zdgxirnvhrvfld7kq2-python3.14-AlexxIT-xiaomi_gateway3-4.3.0 \
  /nix/store/2pz6jk894nrxg82cvfl058svh00by9nd-python3.13-zigpy-zigate-0.14.0-dist \
  /nix/store/7rigj0f4pxskh8xk5wr25f9rv5928ky5-python3.14-bellows-1.2.1 \
  /nix/store/j71p27jhcki30hxfwy6rvy2k7zcs535r-python3.14-zigpy-zigate-0.14.0 \
  /nix/store/86f3q1a9zvp8sxq3rxswrhphd1a4kzch-python3.13-zigpy-deconz-1.1.1 \
  /nix/store/fwffa02aa7kd63pm2a1whl0z14s3w4jr-homeassistant-test-matter-2026.11.3 \
  /nix/store/dn3mhgqwcvxfcfaxsi7f1yk10qbvki2r-python3.13-universal-silabs-flasher-1.3.0-dist \
  /nix/store/7lwq86yp7ppavf4p6ixbljrdwy0pqn4i-python3.14-zigpy-xbee-0.22.0-dist \
  /nix/store/b9vd448xm3w252vn9n68fr3cvpc65nw4-python3.14-zigpy-2.5.1-dist \
  /nix/store/016g4sihrfgk8498y905qn9i876va79i-homeassistant-test-http-2026.11.3 \
  /nix/store/hi4gzdg61057rjpprlm6622czbpr7w3f-python3.13-zigpy-ziggurat-1.2.1-dist \
  /nix/store/52xbm17f7lc4621mkvg393grbr6nmv03-python3.14-zigpy-deconz-1.1.1 \
  /nix/store/hdz1664hdrlx2vvz0qlb5ws0bzfq58yc-python3.13-universal-silabs-flasher-1.3.0 \
  /nix/store/r06lwppi676cchg4i675ikjpws4c2cyy-homeassistant-test-homeassistant_green-2026.11.3 \
  /nix/store/784v3gxg5c7k29jxshxrwaxb01n3alc3-python3.13-zigpy-2.5.1 \
  /nix/store/663j4wg3i3drfal61sfn0wn826sm1gb6-python3.13-zigpy-ziggurat-1.2.1 \
  /nix/store/ki07a4s21mghk5ndl0xg9240fp0lj1dr-homeassistant-test-hassio-2026.11.3 \
  /nix/store/ya4a2gki7rknqyyl3gwv9a9dvasdmad8-homeassistant-test-zwave_js-2026.11.3 \
  /nix/store/37f21c4l7ygnykqkp4ymx0l2z2yc303d-python3.13-zigpy-xbee-0.22.0-dist \
  /nix/store/wknp4pv5s0zyswxqnsa7r4285kfrdnjv-python3.13-zigpy-deconz-1.1.1-dist \
  /nix/store/pxyq1vjj0psz4csbclgrn5gam9n9kcgm-python3.13-zigpy-zigate-0.14.0 \
  /nix/store/hbdgvrfwkjskli4sq5flyyf9pb1mnxip-python3.14-zigpy-ziggurat-1.2.1 \
  /nix/store/hizsd1mixh6k6pr8z1wqz5pqb2rrvk40-python3.14-zigpy-cc-0.5.2 \
  /nix/store/mxk99h430xqh91wp1ls3afnm7k07lsqc-python3.14-zigpy-znp-1.1.1-dist \
  /nix/store/qq8q4wy1mh75azlj0li5xaqy7y4ldkz2-python3.14-zigpy-deconz-1.1.1-dist \
  /nix/store/92i6mmz1kk148kh4g423f4m0glahr06d-python3.13-zigpy-znp-1.1.1-dist \
  /nix/store/1g9vlnwlykf46s9kx5fclyyza9znrffq-python3.14-universal-silabs-flasher-1.3.0-dist \
  /nix/store/1vxhpi6gf80vhf8fzql4cgav4rxm8yls-homeassistant-test-backup-2026.11.3 \
  /nix/store/xyq63wd0xbizdxq3f8cmgcn82m071x7h-python3.13-zigpy-cc-0.5.2 \
  /nix/store/b4nqh2nq5zc20cgx53x2fcjn514hvz8q-python3.14-universal-silabs-flasher-1.3.0 \
  /nix/store/xdyf79v9rdww0pzfyyk2zrf9im027wjw-homeassistant-test-onboarding-2026.11.3 \
  /nix/store/9hnc65sy7jcsrd1hgk7z2pah13hhwnin-homeassistant-test-analytics-2026.11.3 \
  /nix/store/y4l8vgsqd9jbi0hp417sby6lyiqwwm14-python3.13-bellows-1.2.1-dist \
  /nix/store/q4nwlc5s4znnzws224aw05h2c4m77iar-homeassistant-test-raspberry_pi-2026.11.3 \
  /nix/store/xlrf51w2zmny9bjyiiy9l22z6hzz5agw-python3.14-bellows-1.2.1-dist \
  /nix/store/1537qn5xd87cly13sg4sbypbbdr0j8dl-python3.13-zigpy-cc-0.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wk30sh37n7jqzmddj8cz6nmhci546p6-python3.13-bellows-1.2.1-dist \
  /nix/store/g7xnk4d1xcvzcdc4mkykgx7mkkr59q00-homeassistant-test-raspberry_pi-2026.11.3 \
  /nix/store/8p4n84gnviging57r913k91w88v3gi5s-python3.13-zigpy-xbee-0.22.0 \
  /nix/store/wnw42mq05m6p05vrv531fcfmq0mj19n4-homeassistant-test-homeassistant_green-2026.11.3 \
  /nix/store/820khpiai4gck62jax09l2hy0ifa5h64-python3.13-zigpy-ziggurat-1.2.1-dist \
  /nix/store/30wz41qbw1540w1jkq56lraivcf8ka32-python3.13-bellows-1.2.1 \
  /nix/store/apdq1q3d0b313gcqy9pn4yqa6q1axsjr-zigpy-cli-2.0.0 \
  /nix/store/c8xmdvh6ny7b1wzc17rnrza9xmhjkycf-python3.14-AlexxIT-xiaomi_gateway3-4.3.0 \
  /nix/store/3gjalv5mihrv624iqk571l8k1xs932x7-python3.13-zigpy-deconz-1.1.1-dist \
  /nix/store/05saqrlzhia2ly116k19l3lmvc4l0jn4-homeassistant-test-backup-2026.11.3 \
  /nix/store/5d3zmckp93g8qygd0vl6870dvfz8qb2c-python3.13-zigpy-deconz-1.1.1 \
  /nix/store/pzbz1hmifk0sg4rf9xx0v04li3wj25d0-homeassistant-test-analytics-2026.11.3 \
  /nix/store/w4r2zfry3ngqfzxf89pgs0mx721d4sbd-python3.13-zigpy-znp-1.1.1 \
  /nix/store/rk2b8yaaf143k5rhjza4kb8hmvz0k4wq-python3.13-zigpy-zigate-0.14.0-dist \
  /nix/store/iy9r7qgfw249hw3as5204abms55cwdkf-homeassistant-test-matter-2026.11.3 \
  /nix/store/prp7qdy22y60mc7mi5pxqhw82d4cb2xh-python3.13-zigpy-ziggurat-1.2.1 \
  /nix/store/kjya00qf3vg98aggs4v7f97zd1ixb9hx-homeassistant-test-onboarding-2026.11.3 \
  /nix/store/29sg96ys3pdsbh3d0z8g3gda6x8jbgx4-python3.14-zigpy-ziggurat-1.2.1-dist \
  /nix/store/b6h1cl9kivfxn53whd3q35rdnbkr9d61-python3.13-zigpy-xbee-0.22.0-dist \
  /nix/store/nqziwmg6xj72va9hqia09a5apycb9296-homeassistant-test-esphome-2026.11.3 \
  /nix/store/g94f54v0jdp22snmannbynxd3433yahd-python3.13-zigpy-2.5.1-dist \
  /nix/store/fq5fi0ykflavghvl5jyp7mwfbz1bvqyg-python3.14-zigpy-znp-1.1.1-dist \
  /nix/store/0c88pkq5qaxipnlphzbqfrnbb3zma090-python3.14-zigpy-2.5.1 \
  /nix/store/9gywarmac4jvzsvchjibx52my9ckjg7z-homeassistant-test-music_assistant-2026.11.3 \
  /nix/store/xhzm056nkjscgsgikzwsb87b7qialwsk-python3.14-zigpy-zigate-0.14.0 \
  /nix/store/fz06rp9f7h3bda78w8rzb04j108w7lc7-python3.14-zigpy-2.5.1-dist \
  /nix/store/ddk1qyd0iz91s2i1zbyfzngfdrfcpyx2-python3.13-zigpy-zigate-0.14.0 \
  /nix/store/d9gzrqpx872k32d9jpaqk43fsx8baq13-homeassistant-test-http-2026.11.3 \
  /nix/store/5hm2fifjg93bnm629blxk2bwx4x2k6yy-homeassistant-test-mqtt-2026.11.3 \
  /nix/store/a11axlrls2jw4s99sb76di8g8pnyzfym-python3.13-zigpy-znp-1.1.1-dist \
  /nix/store/2yr4lzsfmcfycd3m9m00xjfklva5gwsq-python3.13-zigpy-cc-0.5.2-dist \
  /nix/store/5ylnpmffnpk7bl02iks2rc541zgq616w-python3.14-zigpy-deconz-1.1.1-dist \
  /nix/store/plj6nfq6q0z5cbabmg0mp571snnpnplk-python3.13-zigpy-cc-0.5.2 \
  /nix/store/58w9ivd7hdnqw5ikmkgk84rsqh28gf66-python3.14-zigpy-cc-0.5.2 \
  /nix/store/ggs70llvxmywv7f0am92v33n9p2anrbl-homeassistant-test-hassio-2026.11.3 \
  /nix/store/jjby1j7v27kc11xfm184l9aqikqanjxi-zigpy-cli-2.0.0-dist \
  /nix/store/jdrm1c343f94j65prnj4k91zb923f6rl-python3.14-zigpy-xbee-0.22.0 \
  /nix/store/cc0881w0nhq6fsbmcry5x5bycys9yzw7-python3.13-universal-silabs-flasher-1.3.0-dist \
  /nix/store/40sjnnv0xf6by5d6ld0lhgsyrxfxhq7r-python3.14-zigpy-xbee-0.22.0-dist \
  /nix/store/wyc012kr21cj0zglqbj2z251ksc8f7wg-python3.14-universal-silabs-flasher-1.3.0-dist \
  /nix/store/r9g16l6052mvmy3v9c6hlqwi6mmfcgpz-python3.14-zigpy-znp-1.1.1 \
  /nix/store/vqisv5r2ksvww5gv6n3li7jgarxb9a79-python3.14-bellows-1.2.1 \
  /nix/store/9swdp83cmfbjg2ksil893wc69dm8p2n6-python3.14-zigpy-deconz-1.1.1 \
  /nix/store/ll7if1h11mpcsvam0qrkx6ry3ly4g230-python3.13-universal-silabs-flasher-1.3.0 \
  /nix/store/p7w7is4df46adx0axg18kjfsa5cn85kj-homeassistant-test-zwave_js-2026.11.3 \
  /nix/store/vjc5yifpn905yibyv4mip0x9jnvni56a-python3.14-zigpy-cc-0.5.2-dist \
  /nix/store/bd8jz29yl83yfyrnqr0yjccwlpcn1pkq-python3.14-bellows-1.2.1-dist \
  /nix/store/jmjjhq3k4i6fxqlf0wh2yv71fkva7arf-python3.14-zigpy-zigate-0.14.0-dist \
  /nix/store/gbafvii26igizkh9lf93qvjj1q0wjisv-python3.13-zigpy-2.5.1 \
  /nix/store/l7xc3x03gw68ql1bzsp8vad13qx2sa92-python3.14-zigpy-ziggurat-1.2.1 \
  /nix/store/dzi5504ag2vq2sqj0c5jyrx2vs7ik295-python3.14-universal-silabs-flasher-1.3.0
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.zha-quirks
- python313Packages.zigpy-zboss
- python313Packages.zha
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zigpy-zboss
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.otbr
- tests.home-assistant-components.zha

  :white_check_mark: 32 packages built:

- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.bellows
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python314Packages.bellows
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python314Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher
- tests.home-assistant-components.analytics
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.esphome
- tests.home-assistant-components.backup
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.music_assistant
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zwave_js
- zigpy-cli
- tests.home-assistant-components.matter
- tests.home-assistant-components.http

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python313Packages.zha
- python313Packages.zigpy-zboss
- python313Packages.zha-quirks
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zigpy-zboss
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.otbr
- tests.home-assistant-components.zha

  :white_check_mark: 32 packages built:

- python313Packages.bellows
- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zigate
- python313Packages.zigpy-ziggurat
- python313Packages.zigpy-znp
- python314Packages.bellows
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zigate
- python314Packages.zigpy-ziggurat
- python314Packages.zigpy-znp
- python314Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher
- tests.home-assistant-components.backup
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.esphome
- tests.home-assistant-components.analytics
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.music_assistant
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zwave_js
- zigpy-cli
- tests.home-assistant-components.matter
- tests.home-assistant-components.http
