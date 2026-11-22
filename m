From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-ble-proxy: 1.5.5 -> 1.6.1
Date: Sun, 22 Nov 2026 20:48:47 +0000
Message-ID: <591659.c7085564567@nixpkgs.nixlore.dev>
In-Reply-To: <591659@nixpkgs.nixlore.dev>
References: <591659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591659#issuecomment-7085564567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591659`
Commit: [`3eb4b1ae55739b42e8d60b6a10f0a0149aa62b8d`](https://github.com/NixOS/nixpkgs/commit/3eb4b1ae55739b42e8d60b6a10f0a0149aa62b8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eb4b1ae55739b42e8d60b6a10f0a0149aa62b8d..pull/591659/head))
Merge: [`1c225372bd3a38a3ddd3cf074cf116cc479b1523`](https://github.com/NixOS/nixpkgs/commit/1c225372bd3a38a3ddd3cf074cf116cc479b1523)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45067858092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mg9csp3la1caih2aq3xf15hfv3rm9q9-homeassistant-test-august-2026.11.2 \
  /nix/store/f7vah53914w3yzq7hg3va7v54ls3f7d8-homeassistant-test-switchbot_cloud-2026.11.2 \
  /nix/store/q347bpvnab1xnwp033z6jhg71zzi6prk-homeassistant-test-toon-2026.11.2 \
  /nix/store/53kcygrkkch09fp7210b5y9v0ixcz1ci-homeassistant-test-default_config-2026.11.2 \
  /nix/store/0lv6fypgp0fr9icqn5mmxqm1mr67kr7k-homeassistant-test-owntracks-2026.11.2 \
  /nix/store/ild93vab84s92n7ibhm7pb2inf4pz8an-homeassistant-test-automation-2026.11.2 \
  /nix/store/cvgp0sshdf40naprgd8lnq1jzwik72ld-homeassistant-test-miele-2026.11.2 \
  /nix/store/mw867vwvkr2kvac2h15rq2k1p0niw2sx-homeassistant-test-alexa-2026.11.2 \
  /nix/store/rpqxc333arh6dkwyv1wsdvq6svkim407-homeassistant-test-monzo-2026.11.2 \
  /nix/store/cyr4rvfdffb28anqsnga0bcnj8hlg3pv-homeassistant-test-cast-2026.11.2 \
  /nix/store/j134s1r50b4zh4sz53xh6h226ry1mn3p-python3.13-matter-ble-proxy-1.6.0-dist \
  /nix/store/2qv3m77pngsybgl1zw4hj05bxcnwfpsv-homeassistant-test-google_assistant-2026.11.2 \
  /nix/store/g5im1mw50fl41wibsdp8y272xi5q3sv4-homeassistant-test-mobile_app-2026.11.2 \
  /nix/store/bmj49j9g202gprghpq0xb8xdkjv51ggx-homeassistant-test-yolink-2026.11.2 \
  /nix/store/rdzd4k4w7ckyg2jp4kcxyqhlbzc5d977-homeassistant-test-onedrive_for_business-2026.11.2 \
  /nix/store/gxfxf91w3mhr2b2gpl5qhapj5v22lik4-python3.14-matter-ble-proxy-1.6.0-dist \
  /nix/store/km1nb13wrfirvh22k40ddb1yabz4qcwl-homeassistant-test-abrp-2026.11.2 \
  /nix/store/kv5xhh472pvycgp4yldbmijd2jibx6il-homeassistant-test-rachio-2026.11.2 \
  /nix/store/dwl94y2hylmypq15l04kl04xx07b7px0-homeassistant-test-overseerr-2026.11.2 \
  /nix/store/139x9in17jp91dhr9gk7qm5nym8if1wa-homeassistant-test-loqed-2026.11.2 \
  /nix/store/r9dhbi4pik31rlg62idwbylir0sl6ra9-homeassistant-test-netatmo-2026.11.2 \
  /nix/store/34mhphgza3ra4yz37z68zhyclxm0lcgv-homeassistant-test-withings-2026.11.2 \
  /nix/store/ahdkmg6pdzdhjbawc3nkcfdw4z46jz8v-homeassistant-test-plaato-2026.11.2 \
  /nix/store/gmhpvvmscw2wh6kssk82nn0hw97qw1lf-python3.14-matter-ble-proxy-1.6.0 \
  /nix/store/yvzj9mbgypbi4i0ib3lnsmk2y0zzzhj3-homeassistant-test-yale-2026.11.2 \
  /nix/store/bi7l3kbkwpgy8azvpb2sb975zhdxlrxv-homeassistant-test-matter-2026.11.2 \
  /nix/store/l1ccr009hyma9zd79wz8yzmyyqfqlwgr-python3.13-matter-ble-proxy-1.6.0 \
  /nix/store/c229r6cpl2my9pk78lh7jq6m0rpfd7yv-homeassistant-test-script-2026.11.2 \
  /nix/store/r216yrpqsk63z5m2p5khyrnp327s0j5x-homeassistant-test-http-2026.11.2 \
  /nix/store/4sc9fl92wip5cjy9bvybibsg1mvjwlw6-homeassistant-test-watts-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dlnb527g8y87mrf38hm6gpkd2hvfgi5v-homeassistant-test-cast-2026.11.2 \
  /nix/store/asfxmn0rj1lqjy9qlawpdcaxa0zd0lai-homeassistant-test-toon-2026.11.2 \
  /nix/store/2lrhw151lw7hxdicpxmixxrvnmhsnp8q-python3.14-matter-ble-proxy-1.6.0 \
  /nix/store/0asaj5nqgnz5gb1d29ziv1qdca1pj803-homeassistant-test-yolink-2026.11.2 \
  /nix/store/5m9bxakhbgwg3lpmx82vpxmdn0x68gww-homeassistant-test-script-2026.11.2 \
  /nix/store/5z4ni3zgc1j6jpahd9mfpdkb0f6llrjz-homeassistant-test-http-2026.11.2 \
  /nix/store/cgzzjmdjjm9vsc49dy00hgpwv62i2p0f-homeassistant-test-miele-2026.11.2 \
  /nix/store/8mrpmmxj00n514w9vlk8c7ygm66h51pv-homeassistant-test-owntracks-2026.11.2 \
  /nix/store/p0drq1sddpyngvk7jsx5zxz2kxzlsc1i-homeassistant-test-automation-2026.11.2 \
  /nix/store/grxrjb25020ry57cs1500aqhqdpjr2ay-homeassistant-test-alexa-2026.11.2 \
  /nix/store/vyf8zij7vc5cv8z61k3m478qzwcm0bl7-homeassistant-test-plaato-2026.11.2 \
  /nix/store/pq6g7wz4bsdminiak1yilajz7n4k9xk2-homeassistant-test-switchbot_cloud-2026.11.2 \
  /nix/store/0dm75z7gg8ki641a83bvd6g4ial9l8hg-homeassistant-test-default_config-2026.11.2 \
  /nix/store/gm0wxvkii28rj1al1bcg1svliwhqdlxa-homeassistant-test-overseerr-2026.11.2 \
  /nix/store/sfijm3q6vpa8kk55q88bc4n4m11zfns0-homeassistant-test-onedrive_for_business-2026.11.2 \
  /nix/store/il66k87xdcxfmsr66ayp5jp47c0a8277-homeassistant-test-august-2026.11.2 \
  /nix/store/kd9ykmpwy2sww4wz7lyg5p140dnpqq43-homeassistant-test-abrp-2026.11.2 \
  /nix/store/hqqa978ksm40x287j65c0f79amfqxi1r-homeassistant-test-withings-2026.11.2 \
  /nix/store/dxvvjirn5ccz086p67y570gqz35dbb6f-homeassistant-test-matter-2026.11.2 \
  /nix/store/scwg4bz93iv8a7jnxkfaa9gxg9vv8jaf-homeassistant-test-netatmo-2026.11.2 \
  /nix/store/k2zhik8dmf9l87k2dgi7c1fyijkciqg2-homeassistant-test-mobile_app-2026.11.2 \
  /nix/store/ciff29c4pjniny6kr97d75hiqqlbac5b-homeassistant-test-monzo-2026.11.2 \
  /nix/store/13i2lj8413mgrhcf1gh0x9hhprni3g5h-homeassistant-test-watts-2026.11.2 \
  /nix/store/98n7sqgynz6c4s0965f3m9gn2lz2w8fj-homeassistant-test-rachio-2026.11.2 \
  /nix/store/3xh1plpvg057z0b9lhb51y3x2xvc4fj0-homeassistant-test-loqed-2026.11.2 \
  /nix/store/f80yvkq9l9lvnvic44vnbpzhyjbd7gp0-python3.13-matter-ble-proxy-1.6.0 \
  /nix/store/s0xlmq7p9j2w4nfackkmi6jmz6wbdqzv-python3.13-matter-ble-proxy-1.6.0-dist \
  /nix/store/yrhn1j24gqmqjy7ybwr17bsba5iwmgm1-python3.14-matter-ble-proxy-1.6.0-dist \
  /nix/store/28v58yrcz2vza9zm6blz0py0hhma49d0-homeassistant-test-google_assistant-2026.11.2 \
  /nix/store/21q9vkbh9m03612854s4zdp5k0bsq84l-homeassistant-test-yale-2026.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5zb4y9ql88c8kkb5wc75c0mnmh27ln96-python3.13-matter-ble-proxy-1.6.0 \
  /nix/store/x99q5q5lbh08wq1bzdzviqrkjf40an8m-python3.13-matter-ble-proxy-1.6.0-dist \
  /nix/store/5dkc2cf8vzb5fpxrrlc68659m0b0b9ph-python3.14-matter-ble-proxy-1.6.0 \
  /nix/store/x1yqmy8ki9pm0mn4dhnf0adrq9vvz44r-python3.14-matter-ble-proxy-1.6.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.cloud
- tests.home-assistant-components.onedrive

  :white_check_mark: 28 packages built:

- python313Packages.matter-ble-proxy
- python314Packages.matter-ble-proxy
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.abrp
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.default_config
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.rachio
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.toon
- tests.home-assistant-components.yolink
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.cloud
- tests.home-assistant-components.onedrive

  :white_check_mark: 28 packages built:

- python314Packages.matter-ble-proxy
- python313Packages.matter-ble-proxy
- tests.home-assistant-components.abrp
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.default_config
- tests.home-assistant-components.yolink
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.matter-ble-proxy
- python314Packages.matter-ble-proxy
