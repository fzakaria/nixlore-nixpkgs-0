From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bellows: 1.0.1 -> 1.1.0
Date: Thu, 22 Oct 2026 04:03:48 +0000
Message-ID: <566105.c6332393087@nixpkgs.nixlore.dev>
In-Reply-To: <566105@nixpkgs.nixlore.dev>
References: <566105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566105#issuecomment-6332393087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566105`
Commit: [`6f576af94e1aa9663bdf068353971f9167041e7f`](https://github.com/NixOS/nixpkgs/commit/6f576af94e1aa9663bdf068353971f9167041e7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f576af94e1aa9663bdf068353971f9167041e7f..pull/566105/head))
Merge: [`eca71552026ee09fe8ef0da1aeed3d7e1927de96`](https://github.com/NixOS/nixpkgs/commit/eca71552026ee09fe8ef0da1aeed3d7e1927de96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39719186701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqb88gkjjm3knd4qanwpw3xnlysqdjji-python3.13-zha-2.3.1 \
  /nix/store/g4wn0px5sbjc1xb5nbw3h6h1fx6cpcbq-homeassistant-test-http-2026.10.2 \
  /nix/store/kiwcpzvdzyprxs6ny16nk6ji09b888a7-homeassistant-test-matter-2026.10.2 \
  /nix/store/9xllp57b4b5fbw0b5pdh185y1f3gry5j-homeassistant-test-esphome-2026.10.2 \
  /nix/store/kbyv5psqq2hcb8flva1w66lmx244vrj1-python3.14-universal-silabs-flasher-1.1.0-dist \
  /nix/store/ailicwbcvqgavphlfr49c2rmpz3b14n4-homeassistant-test-homeassistant_sky_connect-2026.10.2 \
  /nix/store/qwa625rg0cql2akp374cdjvl9k57aav8-python3.13-bellows-1.1.0 \
  /nix/store/0ixyhmf99mkrdrrn9sr4qcws2zdbg1gd-python3.14-zha-quirks-2.3.0 \
  /nix/store/smzskiw6xj54p54iay7q6s13ip02i9nr-python3.13-bellows-1.1.0-dist \
  /nix/store/9s7p8a8qz7agz0iznnvx42990smgy8kz-homeassistant-test-zha-2026.10.2 \
  /nix/store/f8f09j2kcjdc9439zpdz601kmk8lqgfn-homeassistant-test-otbr-2026.10.2 \
  /nix/store/zrxbjlixczy54j0s8iw9nflspm12qfqh-python3.14-universal-silabs-flasher-1.1.0 \
  /nix/store/kbqs40jfvjvaj32aa72b81qi7ymjz1b7-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/ppk17cqzkxr2z0djs6j617rb1b5x8y85-homeassistant-test-backup-2026.10.2 \
  /nix/store/s1zgykyy76cpm3jxca21rrr7pchk026m-zigpy-cli-2.0.0 \
  /nix/store/v0zdfq606lzlxxfa3fql2zzar3lxn1s7-python3.13-zha-quirks-2.3.0-dist \
  /nix/store/3rw95a12i4c42p5kg3a6svdwxi6675ix-homeassistant-test-homeassistant_connect_zbt2-2026.10.2 \
  /nix/store/ikrmx2pk4nk9b66y3jd02wk6yglbynv3-homeassistant-test-onboarding-2026.10.2 \
  /nix/store/mlhmfrz90a4aaggz5wljwidj2azr4hy7-homeassistant-test-mqtt-2026.10.2 \
  /nix/store/bs11mx2rvwa3yw97a9vz62p8a7nh6jk1-python3.13-universal-silabs-flasher-1.1.0-dist \
  /nix/store/0629q3xkj3nhkskgrvymq8rnbf4kd6jg-homeassistant-test-hassio-2026.10.2 \
  /nix/store/5i41vlfq4b5mjgg4vmzd08wppq57qb8i-homeassistant-test-homeassistant_yellow-2026.10.2 \
  /nix/store/pal6m0inp1bh4dcy82shrfdpyc3akx51-homeassistant-test-homeassistant_green-2026.10.2 \
  /nix/store/xp457sr6nb8v9qisaswxya1i8lwn617w-python3.14-bellows-1.1.0 \
  /nix/store/vvcs1yxnzq4vl146lzh939nc99m571wy-python3.13-universal-silabs-flasher-1.1.0 \
  /nix/store/gfg7b822x8hc3hpkjgzsg40z7d57vna6-homeassistant-test-raspberry_pi-2026.10.2 \
  /nix/store/c9jj9mijg891x6lvvpn7lpm0fp0mgmjk-zigpy-cli-2.0.0-dist \
  /nix/store/473i7jh58kjz4i7bm0ca1w6149z4kdyl-python3.14-bellows-1.1.0-dist \
  /nix/store/w5i92bli0x0ph27lh0ln30kblcdmmj45-homeassistant-test-zwave_js-2026.10.2 \
  /nix/store/2gc078ia975c9anxwbk623yycsarqrp0-python3.14-zha-2.3.1-dist \
  /nix/store/xjgw30y5pgkl99kvj8lc7f144vscsp1q-python3.14-zha-2.3.1 \
  /nix/store/bp4adja60df3qr6jddpwhr4vk4rl405k-homeassistant-test-analytics-2026.10.2 \
  /nix/store/vphg20jmyvirj8hwjf17skvp6d3pa9xw-python3.14-zha-quirks-2.3.0-dist \
  /nix/store/65icfifddhd54kzqbv1i1w19jzbbsylh-python3.13-zha-quirks-2.3.0 \
  /nix/store/7pk2kf154zixlkcjdbxxapqp43d5p6kq-python3.13-zha-2.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9dn9bnmxfvn2cc4ha9c10078s4xgb9s-python3.14-universal-silabs-flasher-1.1.0-dist \
  /nix/store/nypzkm5hbvsm2jlxywgcsr2g9gij5vss-python3.13-zha-quirks-2.3.0 \
  /nix/store/m5qz5gb461m4qywyn66qnxsdra7pw619-homeassistant-test-otbr-2026.10.2 \
  /nix/store/wasl8k77m10w6czfc54lyw9i2kh5yybg-homeassistant-test-mqtt-2026.10.2 \
  /nix/store/ca67251z36d7sshi36d1dxiv38s74kry-homeassistant-test-onboarding-2026.10.2 \
  /nix/store/jlmjl5y9d30rkxw44kfclbvvrqkvwxsc-python3.14-zha-2.3.1-dist \
  /nix/store/2nk4y2hgwy2cjv1wfkycyiwfx3gzsa60-python3.13-bellows-1.1.0-dist \
  /nix/store/0d2znc9xy4zvskx4m9ya8msxfir0khaf-python3.13-bellows-1.1.0 \
  /nix/store/sqjdvw68556rypb4z989si75qpkgmhmv-homeassistant-test-hassio-2026.10.2 \
  /nix/store/5gvl4mf3ab3023akxjxqww1rrbhi6fbj-python3.14-bellows-1.1.0-dist \
  /nix/store/axpqb9p165qibq74xasnnq5s4y2nh558-homeassistant-test-homeassistant_green-2026.10.2 \
  /nix/store/dlv6hcjy5zgxqnrv06dajmkc0q4sccy5-homeassistant-test-http-2026.10.2 \
  /nix/store/z470psl4g9dxkmnmm0fbi5nwl2cmal6d-zigpy-cli-2.0.0-dist \
  /nix/store/9h3pchlldh76skv705n6kzckgpcb0cvr-homeassistant-test-analytics-2026.10.2 \
  /nix/store/9ajsq8jb4g6qs0yf9v9d3kvsx542d7iw-zigpy-cli-2.0.0 \
  /nix/store/zkvixcmasygx2klfs73j7y1nirvmwrcx-homeassistant-test-raspberry_pi-2026.10.2 \
  /nix/store/hpx0i4bjzvfrl8cwlfqm6xisnqjdgw68-homeassistant-test-homeassistant_sky_connect-2026.10.2 \
  /nix/store/qdy1k09w8zzw3559sy2v55r3cmxcb571-homeassistant-test-zha-2026.10.2 \
  /nix/store/r2n1q690bx61m002wgrz4i9201angdlg-homeassistant-test-zwave_js-2026.10.2 \
  /nix/store/iq60hz29nk76vsv854bylrj4534yk0gi-python3.13-universal-silabs-flasher-1.1.0-dist \
  /nix/store/8acx1aclfr42zfs57dpgphm70a8kcv5s-python3.13-zha-2.3.1-dist \
  /nix/store/zwk32a82zda67g7lnky0rg873pg7fl0i-homeassistant-test-esphome-2026.10.2 \
  /nix/store/k6cdhy0p1xd170xcbmyzvhbslh7jyyal-homeassistant-test-homeassistant_yellow-2026.10.2 \
  /nix/store/ji68h4232s1v674yhgmphsid9m79hla4-python3.14-zha-quirks-2.3.0-dist \
  /nix/store/38v9y1cclii3d93czr8y1g923zxd2a45-python3.14-universal-silabs-flasher-1.1.0 \
  /nix/store/cjs96r78ys1fk3g8w01lnm6cj2pmx9h3-homeassistant-test-matter-2026.10.2 \
  /nix/store/7n008x02ckikhdhhnpk3b00fc1rd12bz-python3.13-universal-silabs-flasher-1.1.0 \
  /nix/store/cwgf19qglpvbphl4zk3xnakvc1lqq3s5-python3.14-zha-quirks-2.3.0 \
  /nix/store/rl67mwjzwwzfybxsds440nn8wpl8rva0-python3.13-zha-quirks-2.3.0-dist \
  /nix/store/0bawfl7iv7034ccldg6gzw4h1lkfyfwd-python3.14-bellows-1.1.0 \
  /nix/store/qff6xhdnl7kc1k45wqiapdkw74gbp0g4-python3.13-zha-2.3.1 \
  /nix/store/s441kqhnibfab9k22g3irq8x8ldwx85x-python3.14-zha-2.3.1 \
  /nix/store/rl0khif05czm5jh874kyzpqbn4d0vg8b-homeassistant-test-homeassistant_hardware-2026.10.2 \
  /nix/store/wfijxklwmvgyfd1zh3ndf525d0rfkad0-homeassistant-test-homeassistant_connect_zbt2-2026.10.2 \
  /nix/store/92pa80fqyzq9a830pbpnvfrsf8cxidfp-homeassistant-test-backup-2026.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- python313Packages.bellows
- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.bellows
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher
- tests.home-assistant-components.analytics
- tests.home-assistant-components.hassio
- tests.home-assistant-components.backup
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.esphome
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.matter
- tests.home-assistant-components.http
- zigpy-cli

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- python313Packages.bellows
- python313Packages.zha
- python313Packages.zha-quirks
- python314Packages.bellows
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher
- tests.home-assistant-components.analytics
- tests.home-assistant-components.backup
- tests.home-assistant-components.esphome
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.mqtt
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.otbr
- tests.home-assistant-components.raspberry_pi
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.matter
- tests.home-assistant-components.http
- zigpy-cli

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
