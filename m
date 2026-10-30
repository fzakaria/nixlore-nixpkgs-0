From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-didl-lite: 1.5.1 -> 1.5.2
Date: Fri, 30 Oct 2026 15:23:13 +0000
Message-ID: <577537.c6526381966@nixpkgs.nixlore.dev>
In-Reply-To: <577537@nixpkgs.nixlore.dev>
References: <577537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577537#issuecomment-6526381966
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 577537`
Commit: [`4bd7844bdc3ac0b56ddbc33e22ee619d0e3de7f4`](https://github.com/NixOS/nixpkgs/commit/4bd7844bdc3ac0b56ddbc33e22ee619d0e3de7f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bd7844bdc3ac0b56ddbc33e22ee619d0e3de7f4..pull/577537/head))
Merge: [`0de09e150b41b9566352b0fd37c07be894f66acc`](https://github.com/NixOS/nixpkgs/commit/0de09e150b41b9566352b0fd37c07be894f66acc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41068641599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjwsmz1y2apihqydr3lb0lp230mr6xa0-python3.14-pywiim-2.3.16 \
  /nix/store/0272452sxanxjg8s2hz809sddiv77h3j-python3.14-openhomedevice-2.7 \
  /nix/store/4bl24ad58rhadyzb9w4gb2sfa7vis163-python3.14-python-didl-lite-1.5.2-dist \
  /nix/store/s39cbfbbqfwis8l8z04qh52ghq3xzfic-python3.14-python-songpal-0.16.2-dist \
  /nix/store/3m41jjfi4xi93cgxcnrxv65zp79zn6r2-homeassistant-test-wiim-2026.10.4 \
  /nix/store/cck7ilysf481mprd6h11qcp6v3f91f19-homeassistant-test-upnp-2026.10.4 \
  /nix/store/bfmqnl0gxbskx4sfnqn59abhc6r6s29l-homeassistant-test-default_config-2026.10.4 \
  /nix/store/3621kzcvd75lk7zdgmg0as7gl8na68ad-python3.13-python-songpal-0.16.2-dist \
  /nix/store/xvqngyygjnqz6csgihs3scsny6hrbbkp-homeassistant-test-songpal-2026.10.4 \
  /nix/store/74a5gjja43cv8d7yi8y8a1sgz54bw8ss-python3.13-python-didl-lite-1.5.2 \
  /nix/store/jhpvjmbysyysdkimslhbwxlswgjz3zjx-python3.14-python-linkplay-0.2.14 \
  /nix/store/8s8lm2bfqyiw3ghsflj8ijn0mrvdin8h-python3.14-pywiim-2.3.16-dist \
  /nix/store/6fw7jrcqdkqy62nzqzqq3mvk8rwfn8mj-python3.13-openhomedevice-2.7-dist \
  /nix/store/0dimkqszs833ljsigqd196l54isd92bk-python3.13-devialet-1.5.7 \
  /nix/store/rwpn9pcf8cidfcgrvy68c76zd490bvm4-python3.14-devialet-1.5.7 \
  /nix/store/7l7wcfrryfacxi0x6lb2i8kdvbfqq7sm-python3.13-wiim-0.3.2 \
  /nix/store/4jc6xq5fxfh0pipb7kbhr4inzx6dwm79-python3.13-async-upnp-client-0.49.0-dist \
  /nix/store/vnslv61lgjajiqln0qy7n619w194jzb8-python3.14-python-songpal-0.16.2 \
  /nix/store/330k4bvk48qbgsmkp650ml1iw3craqfs-python3.13-python-didl-lite-1.5.2-dist \
  /nix/store/liqyrgylrzq6i0vlkpvs16mz707avc6b-python3.14-openhomedevice-2.7-dist \
  /nix/store/6spx482d1gdrpvn32hnzymcgicjd897x-python3.14-devialet-1.5.7-dist \
  /nix/store/k14m6vi0dd0ibdvay0lfh9k9fd8n0s22-homeassistant-test-dlna_dms-2026.10.4 \
  /nix/store/l2467i1axrfgsnlazk61ankmp8zawhrr-python3.14-python-didl-lite-1.5.2 \
  /nix/store/3mjyd6rlvnvi0mb4bsdqi6856gn1ijhy-homeassistant-test-yamaha_musiccast-2026.10.4 \
  /nix/store/f9nfb0cnkg4qrp7c04skyhl1ymnrb5v3-homeassistant-test-yeelight-2026.10.4 \
  /nix/store/86xvpjsiy6hpzx6qh6hq1imqrcfd4jnd-homeassistant-test-linkplay-2026.10.4 \
  /nix/store/5l0v3l99yp979bwknzgzy6j40rc4d4s9-music-assistant-2.10.8 \
  /nix/store/75vzhlj8lxzmr61yygyg9kg8skc6s50g-homeassistant-test-dlna_dmr-2026.10.4 \
  /nix/store/1fb7fi6b9bdi00p60n9zb2gv6nphalsc-python3.13-openhomedevice-2.7 \
  /nix/store/1bk37qfynxkc0haqm1h5g4s8ckq649ww-homeassistant-test-braviatv-2026.10.4 \
  /nix/store/5lflg7c0wvn0jsmgjw0l65c11hsx25aw-python3.13-wiim-0.3.2-dist \
  /nix/store/84f4yxnrvlfhmxyw7hsglay263z93bl5-homeassistant-test-lyngdorf-2026.10.4 \
  /nix/store/7hr736k317s5w1my6jym3bq9lz2bjiqp-python3.14-async-upnp-client-0.49.0 \
  /nix/store/7cpfj68ydm3zppafxk6pqbah7r2l1ifd-python3.13-devialet-1.5.7-dist \
  /nix/store/gswhycc96yzd1aq8jifv8mfxw3pfj0ss-python3.13-python-linkplay-0.2.14-dist \
  /nix/store/bmxvgf7b2jrbm0gv888nxvq7zn9z1478-homeassistant-test-ssdp-2026.10.4 \
  /nix/store/x7pvbwd2vsj7rqk79gvk6vcp19mmz1mb-homeassistant-test-devialet-2026.10.4 \
  /nix/store/2x8f6z1wr8in46x38gifcpi2bjknwl8f-homeassistant-test-sonos-2026.10.4 \
  /nix/store/4a359zrbmpir41igfrib3fy488zkd815-python3.13-python-linkplay-0.2.14 \
  /nix/store/r8d5a8n2q3mzclmfs354yw2nsra504ny-python3.13-pywiim-2.3.16-dist \
  /nix/store/iqzza0118s1w86rxs6gccir4wp44jmja-python3.13-python-songpal-0.16.2 \
  /nix/store/is8kr52j9grv6wrhb5wsipc3miskbjqk-python3.14-wiim-0.3.2 \
  /nix/store/z0jv9r3w5957qff393d8mpv5043f3351-python3.14-SukramJ-homematicip_local-2.12.1 \
  /nix/store/cvj9vmqjb4dvpvnb0ywkf57jxi422nxl-homeassistant-test-samsungtv-2026.10.4 \
  /nix/store/a2k5fhajw4pa8ni0dm02ylc9f51cb5sj-python3.13-pywiim-2.3.16 \
  /nix/store/q8hfzl0ixshw5ylnlnjsagvwkr07b6g2-homeassistant-test-openhome-2026.10.4 \
  /nix/store/irxxqfmiaslhjpkx1hwp8x58d608ai8w-python3.14-wiim-0.3.2-dist \
  /nix/store/z3z9nxvi0cphz6nynyn06idxnbsz77sa-python3.14-python-linkplay-0.2.14-dist \
  /nix/store/326nan2y05i9ab07riwrgkjzy5i0yx0m-python3.13-async-upnp-client-0.49.0 \
  /nix/store/rb82gxbfmn3r0pbskwyvk98cjhpnlwhz-python3.14-async-upnp-client-0.49.0-dist \
  /nix/store/mrpvdpkvrzfz7xr3lnnzhp6irragcdxs-music-assistant-2.10.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqjj7w4g55g9zfzd1scf0lr23bxr79qp-homeassistant-test-braviatv-2026.10.4 \
  /nix/store/8ngcs2mw0d7hvhij7fh249f9p2ynyx57-python3.13-openhomedevice-2.7-dist \
  /nix/store/y3ry9v6flzsab6qmawh2fkxs0rskby9h-homeassistant-test-dlna_dms-2026.10.4 \
  /nix/store/r4yr1svh5yvab39x7gdg4s2w27c3yk5f-python3.13-wiim-0.3.2-dist \
  /nix/store/0ha7c8ccmw1nm7d1ny1by7vbrclv8h87-homeassistant-test-ssdp-2026.10.4 \
  /nix/store/ghm5blmhmbz332p8dxyns0mbmvinfx0k-python3.13-async-upnp-client-0.49.0 \
  /nix/store/mpncagimr6ah5wn3p3wxm32lyfqik2sv-python3.14-async-upnp-client-0.49.0-dist \
  /nix/store/09ipfpg698mb3zbrvfd0ibh7i56n38p7-python3.13-python-songpal-0.16.2-dist \
  /nix/store/frv9f2w1rhyfwk35s8gnywf22cjihfs4-python3.14-python-didl-lite-1.5.2-dist \
  /nix/store/rg4fmm4i39gaz3y3hyizk13fgaqjwjf2-python3.13-devialet-1.5.7-dist \
  /nix/store/83d64gr23mx5wdc4zmdwkfpyib1qpwd9-homeassistant-test-yamaha_musiccast-2026.10.4 \
  /nix/store/yh0ykl8ckamz225w33v1m8g8lpwhj7z2-python3.14-python-linkplay-0.2.14-dist \
  /nix/store/ll1i4m5ldrpi1077srl1kcm2c98dlfdp-homeassistant-test-openhome-2026.10.4 \
  /nix/store/5lgvj746wak8551l3frkr60yidndw3na-music-assistant-2.10.8-dist \
  /nix/store/4752h98df27gspyhp52fs1s0gi87yry3-python3.14-pywiim-2.3.16-dist \
  /nix/store/nabj08a8v58zv3fvl26850nay5c08kgp-python3.13-python-linkplay-0.2.14 \
  /nix/store/js8apispwmz9j89qblvgiq1pam1azy71-python3.14-pywiim-2.3.16 \
  /nix/store/cjr63g2xd5pxf7lv268lprczk2w3dsrl-python3.14-wiim-0.3.2 \
  /nix/store/x0r3cfa69z13zspxkqcwv55g3qkfw2ny-python3.13-python-songpal-0.16.2 \
  /nix/store/hv9z44jc489h19h5n0f65nfjia8jk4ml-python3.13-python-linkplay-0.2.14-dist \
  /nix/store/8chkp9cgkskximwv13hciwldvaskcycb-homeassistant-test-wiim-2026.10.4 \
  /nix/store/a3rdamqfbh7nnp36gd3gics4d0kgk2m4-homeassistant-test-linkplay-2026.10.4 \
  /nix/store/vzbk1abjvvzxgvg3cmclr08rpr1vbql1-python3.13-pywiim-2.3.16-dist \
  /nix/store/4xa8r4rdi13kkwiplhzj5xwilxilljv7-python3.14-async-upnp-client-0.49.0 \
  /nix/store/6qik7sq20rzzhxqafjawdhfyggjilqc4-homeassistant-test-samsungtv-2026.10.4 \
  /nix/store/dykz691i84l0afxgsd42c3s64yawz1xc-homeassistant-test-devialet-2026.10.4 \
  /nix/store/k1x4qndc39d6vy8kjffvrzxzanhw1xfk-python3.14-openhomedevice-2.7 \
  /nix/store/any7gdzihqhq9srfj6q2wsdjl2wr0drw-python3.14-devialet-1.5.7-dist \
  /nix/store/0pmwjkc6nkm0qskw8h725lmbbbz3m48y-python3.14-devialet-1.5.7 \
  /nix/store/nnr1bcqcggbzgf89cni4psxdfy2783nr-python3.14-python-songpal-0.16.2 \
  /nix/store/23vwlmahv18h746x5w46qiv0icxx8cj5-homeassistant-test-songpal-2026.10.4 \
  /nix/store/9d5a3hf72nwq7h4rna6dry9g2zy7kp92-python3.14-wiim-0.3.2-dist \
  /nix/store/a39z7lvl8yjq339ichpas6m0vj02afv0-homeassistant-test-dlna_dmr-2026.10.4 \
  /nix/store/wki6q85kdq4vd9s8assz10pwv7p7fvm3-homeassistant-test-yeelight-2026.10.4 \
  /nix/store/v24q5dplbcr0js1fzlpjns061bq0nlqb-python3.14-openhomedevice-2.7-dist \
  /nix/store/h15k63185jxzdlq64692pmskp3vw6w6r-python3.13-openhomedevice-2.7 \
  /nix/store/a2m58q5nc6bgm50whjcnw1pb17djm992-python3.13-devialet-1.5.7 \
  /nix/store/y5h614s4vw5irk9wlw6d1imxcs4hq4i7-python3.14-python-songpal-0.16.2-dist \
  /nix/store/d4swvlf63ikxxrl9fp9l1d7j0ywvkyiy-python3.13-python-didl-lite-1.5.2 \
  /nix/store/2jinbvfxwb3igw6is074s52xh97z0gjx-python3.14-python-didl-lite-1.5.2 \
  /nix/store/03w91a5hmvmbilish14c5rdmmljclg03-homeassistant-test-lyngdorf-2026.10.4 \
  /nix/store/8h72z3a5gs6jlxv2khpkkrb6qq3k9p0b-python3.13-wiim-0.3.2 \
  /nix/store/fcvrvbargh51xd8njg5q372ry2n60y0q-homeassistant-test-sonos-2026.10.4 \
  /nix/store/hyh39dpwxhrz58263lm45d9n846gjhwb-python3.13-pywiim-2.3.16 \
  /nix/store/a51vx7m4i7khww7z2ndbz8gii74flzrg-homeassistant-test-upnp-2026.10.4 \
  /nix/store/6lyr0fg45239sdbzm6fbrsy4g7s83xy5-python3.14-SukramJ-homematicip_local-2.12.1 \
  /nix/store/gd59fswfx7iqvdw2z9fj6fbza43xag72-python3.13-async-upnp-client-0.49.0-dist \
  /nix/store/15hd2q13hgrk5l429191jiwcg0ic62vi-music-assistant-2.10.8 \
  /nix/store/8zkl7m49lhyxzqbr90dp7w0gdjvyp80w-python3.13-python-didl-lite-1.5.2-dist \
  /nix/store/7nx3a8rp6mbv0il2wqlaryyxsfhgi5jv-homeassistant-test-default_config-2026.10.4 \
  /nix/store/3z1mh4jqiysx7a4ybmbq8d4d00sh4jcc-python3.14-python-linkplay-0.2.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4bmp0s0v0079qzc9k72xk3ih2zqcsbn7-python3.14-python-didl-lite-1.5.2 \
  /nix/store/m88fvfhmq32zhadx3yiybqn7qx5zsin4-python3.13-python-didl-lite-1.5.2 \
  /nix/store/3fav5bvxpc0f3qlibqhv11hgm6f0256h-python3.14-python-didl-lite-1.5.2-dist \
  /nix/store/3isf7q3ls44xvl2xah3bf84wfbhly36n-python3.13-python-didl-lite-1.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 34 packages built:

- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.openhomedevice
- python313Packages.python-didl-lite
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.pywiim
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.openhomedevice
- python314Packages.python-didl-lite
- home-assistant-custom-components.homematicip_local
- python314Packages.python-linkplay
- python314Packages.python-songpal
- python314Packages.wiim
- tests.home-assistant-components.braviatv
- python314Packages.pywiim
- tests.home-assistant-components.devialet
- tests.home-assistant-components.dlna_dmr
- tests.home-assistant-components.dlna_dms
- tests.home-assistant-components.linkplay
- tests.home-assistant-components.lyngdorf
- tests.home-assistant-components.openhome
- tests.home-assistant-components.samsungtv
- tests.home-assistant-components.songpal
- tests.home-assistant-components.sonos
- tests.home-assistant-components.ssdp
- tests.home-assistant-components.upnp
- tests.home-assistant-components.wiim
- tests.home-assistant-components.yamaha_musiccast
- tests.home-assistant-components.default_config
- tests.home-assistant-components.yeelight
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.openhomedevice
- python313Packages.python-didl-lite
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.pywiim
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.openhomedevice
- python314Packages.python-didl-lite
- python314Packages.python-linkplay
- python314Packages.python-songpal
- home-assistant-custom-components.homematicip_local
- python314Packages.wiim
- python314Packages.pywiim
- tests.home-assistant-components.braviatv
- tests.home-assistant-components.devialet
- tests.home-assistant-components.dlna_dmr
- tests.home-assistant-components.dlna_dms
- tests.home-assistant-components.linkplay
- tests.home-assistant-components.lyngdorf
- tests.home-assistant-components.openhome
- tests.home-assistant-components.samsungtv
- tests.home-assistant-components.songpal
- tests.home-assistant-components.sonos
- tests.home-assistant-components.ssdp
- tests.home-assistant-components.upnp
- tests.home-assistant-components.wiim
- tests.home-assistant-components.yamaha_musiccast
- tests.home-assistant-components.yeelight
- tests.home-assistant-components.default_config
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python313Packages.async-upnp-client
- python313Packages.devialet
- python313Packages.openhomedevice
- python313Packages.python-linkplay
- python313Packages.python-songpal
- python313Packages.wiim
- python314Packages.async-upnp-client
- python314Packages.devialet
- python314Packages.openhomedevice
- python314Packages.python-linkplay
- python314Packages.python-songpal
- python314Packages.wiim

  :white_check_mark: 2 packages built:

- python313Packages.python-didl-lite
- python314Packages.python-didl-lite
