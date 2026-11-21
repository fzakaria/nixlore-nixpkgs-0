From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.9 -> 4.6.10
Date: Sat, 21 Nov 2026 01:00:24 +0000
Message-ID: <590193.c7054694427@nixpkgs.nixlore.dev>
In-Reply-To: <590193@nixpkgs.nixlore.dev>
References: <590193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590193#issuecomment-7054694427
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590193`
Commit: [`71957cfe2dc767e2f8b9d6192124f2a5c376199b`](https://github.com/NixOS/nixpkgs/commit/71957cfe2dc767e2f8b9d6192124f2a5c376199b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71957cfe2dc767e2f8b9d6192124f2a5c376199b..pull/590193/head))
Merge: [`a6ea82970e345ef461d522643df702a01827e688`](https://github.com/NixOS/nixpkgs/commit/a6ea82970e345ef461d522643df702a01827e688)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44838612430/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3gf13llbnxlfxar7vs95mn6l9msgb8p-python3.14-python-roborock-7.15.2-dist \
  /nix/store/kvlnd8c4vpgibv5dbh3rch0yybg83ns6-hfinger-0.2.2-dist \
  /nix/store/x0skagq38ca02mc0pwf1xrgcmiqnfr6r-wireshark-cli-4.6.10-dev \
  /nix/store/wj1bzxffpy67sypavr50r8qh08nx319a-airgorah-0.8.1 \
  /nix/store/0vw66l9a6yhwsyx138gllryc5fpsy013-python3.14-python-roborock-7.15.2 \
  /nix/store/dkw1625slz5fafi0xkj6ccrsk58gzy22-wifite2-3.0.0-dist \
  /nix/store/m5wigkk49xizh2p96ihrc8n116llvynl-ostinato-1.3.0 \
  /nix/store/5yimib9bz5dg2bwrhgzf64c66sy99bjg-homeassistant-test-roborock-2026.11.2 \
  /nix/store/zh14n76qvw6ifcycdkdfc29lvpjss8xi-wireshark-qt-4.6.10-dev \
  /nix/store/g1q3qa0wj5v1d2dcjdk3b8f843lnqipw-wifite2-3.0.0 \
  /nix/store/siw9bnqwsnsdq2s32b0hkwhnd7s1lg89-python3.14-dissect-cobaltstrike-1.3.0 \
  /nix/store/ybfxzlh7svan2w2zvpczvwwr6ipi8jc9-python3.13-python-roborock-7.15.2 \
  /nix/store/qxfbdn6a764qfk7cypgaf8rybmhxrh7r-wireshark-cli-4.6.10 \
  /nix/store/n08wb8w7y4p67dw4bnpbwpnla6xphqgf-python3.13-pyshark-0.6 \
  /nix/store/1pafh9bws875ygdcgp079l0db7iq7817-dbmonster-0-unstable-2022-09-17 \
  /nix/store/mj5qrsbyjsfa4ayx93440lrkj5p16m3f-python3.13-dissect-cobaltstrike-1.3.0-dist \
  /nix/store/sh2a1z22b0y7mkhc2p658xy53wpn1scl-python3.14-manuf-1.1.5 \
  /nix/store/21l2xiwppr10s7iqa2lv4alwgca5v1f1-python3.14-pyshark-0.6 \
  /nix/store/khvivrgksgl2xf6fy75r7hqf345ax62a-compactor-1.2.3 \
  /nix/store/kwvcr0x11is55f2gq9m77wdp6pzq95cd-python3.13-manuf-1.1.5 \
  /nix/store/kgxmgbjgk92qg7ypba587y46s7wfw6n1-hfinger-0.2.2 \
  /nix/store/iq6yxfk7x6q1ia9wpyv47vyp8mp25jk6-python3.13-python-roborock-7.15.2-dist \
  /nix/store/0aysn9mz31gbqhh0lwy3v8z042nx9yi8-python3.13-pyshark-0.6-dist \
  /nix/store/5vbc5b8ff3s791s0nkq572fjdwk19ay3-python3.13-manuf-1.1.5-dist \
  /nix/store/zw00fbmhgl5yypsrjv59xp3inl6kbpi2-qtwirediff-0-unstable-2026-06-10 \
  /nix/store/0c36sij36pfyfppn6g2szrgfnclm51d2-termshark-2.4.0 \
  /nix/store/228g73rjdv40szmwj1ar477zvg6gkdcz-wireshark-qt-4.6.10 \
  /nix/store/clhvwa1g74hq7ahbimmccz14dr1mvirj-python3.14-pyshark-0.6-dist \
  /nix/store/fljg7bdh5z5i1vag08la80wcbb8zc3jr-python3.13-dissect-cobaltstrike-1.3.0 \
  /nix/store/a0n65wx3s81ha70mgpfv14fb25ijyl0x-python3.14-dissect-cobaltstrike-1.3.0-dist \
  /nix/store/c2xp4bm54qxip52kl060wcwfzbibcnfc-python3.14-manuf-1.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3rhafknifnsmp714jnibhz4rfvagnwz-wireshark-qt-4.6.10 \
  /nix/store/6jb2vx1r1ry7sjmyi03r4cq0rzxkk9ai-python3.14-python-roborock-7.15.2-dist \
  /nix/store/8xsapx5v6smwy5dcik4crn2sbp7jm9mi-python3.13-python-roborock-7.15.2 \
  /nix/store/a37hxcfgs8agq9yxdrr0d7pxgczlpbbr-homeassistant-test-roborock-2026.11.2 \
  /nix/store/a0d77dircz4xqva7rdnk9k4c949h4cfx-wireshark-cli-4.6.10-dev \
  /nix/store/fd6aq0dvx06n3zq891w01a5vzyrs4gm9-python3.13-manuf-1.1.5 \
  /nix/store/pg69b4hi2im1db9sj4ig3pfkmimazv7n-python3.13-manuf-1.1.5-dist \
  /nix/store/7y3gsyglswgxlrxf1vffixh8gz65xr5a-python3.13-dissect-cobaltstrike-1.3.0-dist \
  /nix/store/niq5jqmnzy81brpyxirsqn65jrzaa03c-python3.13-pyshark-0.6 \
  /nix/store/82kv5byf35hhlzl24skj4kcjvi7akzip-airgorah-0.8.1 \
  /nix/store/k3pfrbhscvvchbg3fw2blhki1lz883fp-hfinger-0.2.2 \
  /nix/store/5sraq1jhjf534rrr62s5rw9gw2dcp5m3-wireshark-qt-4.6.10-dev \
  /nix/store/8vazr90k2zzvj3c9qbdb48cchz9c8d66-wifite2-3.0.0-dist \
  /nix/store/0z3nvfj2rvslysm2nr7sj79g39dg786m-hfinger-0.2.2-dist \
  /nix/store/1hjapv89v95lq7fw73r8m28hb74aiiwn-python3.14-python-roborock-7.15.2 \
  /nix/store/parrdwpf9amnd2gwjyz1y03hyf3qnfwi-python3.13-python-roborock-7.15.2-dist \
  /nix/store/jgfvbh5ag13cz6m6d622qw348pqk8gfd-wireshark-cli-4.6.10 \
  /nix/store/9v1fsc9v9cp9m9j7jm47qm33w67pssxa-python3.14-manuf-1.1.5 \
  /nix/store/zn2brdcfmnm03n7vcbjj8gmhf3jf8d0w-dbmonster-0-unstable-2022-09-17 \
  /nix/store/q34d9q81a27m6mn1wbq4kcplm03q72aq-qtwirediff-0-unstable-2026-06-10 \
  /nix/store/52gjpi54h8y06dqqi0pc9pwkvk8gpv3v-python3.14-dissect-cobaltstrike-1.3.0 \
  /nix/store/kzvip85lix4a83cn2srqip28h5c2qy36-termshark-2.4.0 \
  /nix/store/976lj9xj914iqk6jlg693w86ir0f9a8p-python3.13-dissect-cobaltstrike-1.3.0 \
  /nix/store/i4jkhwl4j6nzmslwvq2j899f2r88ncps-wifite2-3.0.0 \
  /nix/store/77hja5682l9qf20dkqksw9m1wl685a2s-python3.14-pyshark-0.6 \
  /nix/store/yiczcs8z74qxh758vddy9l3bzimhqcyd-python3.14-dissect-cobaltstrike-1.3.0-dist \
  /nix/store/wyf2q4bdl1nxwqyr599gs6jldma8xf7s-python3.14-pyshark-0.6-dist \
  /nix/store/902vycha1y191j75f5rcif0v0licjx7v-python3.13-pyshark-0.6-dist \
  /nix/store/jjhcs2ndz2hms7wmgnbx5cqgk4kklk73-compactor-1.2.3 \
  /nix/store/chiv55ra3hqsbdmgyk69k6nxb7x7hhbl-python3.14-manuf-1.1.5-dist \
  /nix/store/l3wka4spl8cac77j7s8vcd6n5gz0dhfz-ostinato-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/madbqyaz9xsj9a5zn23sr9piji7w8fh0-hfinger-0.2.2-dist \
  /nix/store/f1sq10by2kgal70pkw0w6bz6maafflin-wireshark-cli-4.6.10-dev \
  /nix/store/jrwz5l48aij4sq38miljwxilfccslndf-hfinger-0.2.2 \
  /nix/store/jrzz56qal5hb50kw1wblr5a1mfj0sbkz-wireshark-qt-4.6.10-dev \
  /nix/store/bgc82higmazyvz30ggy2iy1b0c95agag-termshark-2.4.0 \
  /nix/store/a1xljr7j06sc3br25cgclncck0hrhqb5-wireshark-qt-4.6.10 \
  /nix/store/k9la40d197g7z2wyps77mwkl5g2i0hfv-wireshark-cli-4.6.10
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ghost
- python313Packages.pex-entysec
- python314Packages.pex-entysec

  :white_check_mark: 19 packages built:

- compactor
- dbmonster
- hfinger
- airgorah
- ostinato
- python313Packages.manuf
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.manuf
- python314Packages.pyshark
- python314Packages.python-roborock
- qtwirediff
- termshark
- python313Packages.dissect-cobaltstrike
- tshark (wireshark-cli)
- wifite2
- python314Packages.dissect-cobaltstrike
- wireshark
- tests.home-assistant-components.roborock

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ghost
- python313Packages.pex-entysec
- python314Packages.pex-entysec

  :white_check_mark: 19 packages built:

- compactor
- dbmonster
- hfinger
- airgorah
- python313Packages.manuf
- ostinato
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.manuf
- python314Packages.pyshark
- python313Packages.dissect-cobaltstrike
- qtwirediff
- python314Packages.python-roborock
- termshark
- tshark (wireshark-cli)
- python314Packages.dissect-cobaltstrike
- wifite2
- wireshark
- tests.home-assistant-components.roborock

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.dissect-cobaltstrike
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.dissect-cobaltstrike
- python314Packages.pyshark
- python314Packages.python-roborock

  :white_check_mark: 4 packages built:

- hfinger
- termshark
- tshark (wireshark-cli)
- wireshark
