From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 1.4.0 -> 1.5.5
Date: Tue, 03 Nov 2026 05:17:16 +0000
Message-ID: <581797.c6596081622@nixpkgs.nixlore.dev>
In-Reply-To: <581797@nixpkgs.nixlore.dev>
References: <581797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581797#issuecomment-6596081622
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581797`
Commit: [`41b49b4ecae93de730cda022995f48adfd4a2541`](https://github.com/NixOS/nixpkgs/commit/41b49b4ecae93de730cda022995f48adfd4a2541) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41b49b4ecae93de730cda022995f48adfd4a2541..pull/581797/head))
Merge: [`b05ac14117006d60b0064ca8be2181087e81ba3e`](https://github.com/NixOS/nixpkgs/commit/b05ac14117006d60b0064ca8be2181087e81ba3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41582033268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxvz2zsgnabvd26c1df6iax36nz99vwq-homeassistant-test-yolink-2026.10.4 \
  /nix/store/3gk7r7w766ffb7wmgck8i9m88qmw2g6v-homeassistant-test-overseerr-2026.10.4 \
  /nix/store/899cg94nvy2jvn8n8mgwpwpszadzhkzy-homeassistant-test-cast-2026.10.4 \
  /nix/store/h2azdr4db345hs0h46nlnj3ix33361sb-homeassistant-test-onedrive_for_business-2026.10.4 \
  /nix/store/wbn5in6fqyn35xv5xwsjlw0saw6szwlc-python3.14-matter-python-client-1.5.5 \
  /nix/store/hs12mm6f7p5da76l8a77nh8m27b2xbjv-homeassistant-test-onedrive-2026.10.4 \
  /nix/store/6jnljvimjjnw6pahl3srgpp9q1pzczkl-homeassistant-test-switchbot_cloud-2026.10.4 \
  /nix/store/35dh84g0nga7mdvgmsg8cn5sxb989075-python3.13-matter-python-client-1.5.5-dist \
  /nix/store/avykr5lsi9yz8d7r88b5z1zfb4rai00q-homeassistant-test-default_config-2026.10.4 \
  /nix/store/4b5sgnyclw4l8gb8flvmqsivpfpw6f53-homeassistant-test-watts-2026.10.4 \
  /nix/store/7r50zcawhvwb6q94g2rcfcckm9ddn3i2-homeassistant-test-mobile_app-2026.10.4 \
  /nix/store/rw40fdbagm5cjhh2bvyg7wak8ixyw64k-homeassistant-test-google_assistant-2026.10.4 \
  /nix/store/r2jwanpk72crkmvx450jxkl0argbv7xq-homeassistant-test-automation-2026.10.4 \
  /nix/store/nsk4803lkk974jpi0qwa8am4w23xhqwr-homeassistant-test-loqed-2026.10.4 \
  /nix/store/9mzm8cj8wzfg2pgzsabfcald9qg6q4yp-homeassistant-test-yale-2026.10.4 \
  /nix/store/208ifi5zakz68f3pnip5jq7m9958g52i-homeassistant-test-monzo-2026.10.4 \
  /nix/store/310qiqf7wv52nlqwl645ag8npw4vqb6p-homeassistant-test-august-2026.10.4 \
  /nix/store/7raqshlfxj9ff76s8aawh1dd56kq242f-python3.13-matter-python-client-1.5.5 \
  /nix/store/81fjbrbrz0da3nwfiily3m2y3nbm93w9-homeassistant-test-rachio-2026.10.4 \
  /nix/store/2xlxcfdz13d68ycmhmmi96jq6szgssc5-homeassistant-test-cloud-2026.10.4 \
  /nix/store/rl554j1x927pmgklwvlkz8g9444f6x9a-homeassistant-test-miele-2026.10.4 \
  /nix/store/dx11pd29ysrglj9aq32ak101x17a74xk-python3.14-matter-python-client-1.5.5-dist \
  /nix/store/l6y77w7i1095cpv6n6mrsizwsrkq31gd-homeassistant-test-alexa-2026.10.4 \
  /nix/store/lg8v2cfnycf2vn8zaay5cwqhi80vwkg0-homeassistant-test-owntracks-2026.10.4 \
  /nix/store/1i3ag6axv5nk7b49m7ikvj54hy81hmn6-homeassistant-test-script-2026.10.4 \
  /nix/store/xhs4chld3xqmp6ga38pvi1rgk5pifyfy-homeassistant-test-toon-2026.10.4 \
  /nix/store/xfm359q5racpvdr5bwbmnv2wijqcm2wv-homeassistant-test-plaato-2026.10.4 \
  /nix/store/h0zgx57psjzgvivsv77wm2whp62mcf1k-homeassistant-test-withings-2026.10.4 \
  /nix/store/6xkaqrgsbzgizyklfyfkmy6rx8jiaarq-homeassistant-test-http-2026.10.4 \
  /nix/store/gmm4lyd95hlmvs0281r2j1hxj97kslll-homeassistant-test-netatmo-2026.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ys7n3cia96gvk9k93sphyk1l5whl9jmc-homeassistant-test-yolink-2026.10.4 \
  /nix/store/fjkf8xg5p30h81k1vw0qih2hsjnpycyv-homeassistant-test-withings-2026.10.4 \
  /nix/store/4z9bb1q7wi1plpqha1qnnm3l5zl63vvf-homeassistant-test-onedrive-2026.10.4 \
  /nix/store/lq22a4wvi8gbyj7i08vb0jpd9qq2nr8j-python3.13-matter-python-client-1.5.5 \
  /nix/store/bsl22vl9h1911xgm6azzvhdrdkwsmgl4-homeassistant-test-monzo-2026.10.4 \
  /nix/store/l52cknvnj1ggfi0ynamcahjcgifhfmfw-homeassistant-test-switchbot_cloud-2026.10.4 \
  /nix/store/mlk2ycsza9lbkbyyqlg26zq01ak0c9f3-homeassistant-test-watts-2026.10.4 \
  /nix/store/xcgx90s5i1bwr73ida9ckb1fkpxbmkam-homeassistant-test-miele-2026.10.4 \
  /nix/store/arkr48v0751ydgxxmgziy6xz14mjp32v-python3.14-matter-python-client-1.5.5-dist \
  /nix/store/h7h293clbz3g7w1g121vcjjdf73w1ysj-homeassistant-test-toon-2026.10.4 \
  /nix/store/as3l0ryrk8b6a7f047n18v1llfi8kfs4-homeassistant-test-mobile_app-2026.10.4 \
  /nix/store/zm9zcljnw525w30fd6dr7ar6maxvf209-homeassistant-test-cast-2026.10.4 \
  /nix/store/638ycnpfzjlpfm7nkf688m6skbd9lwn8-python3.13-matter-python-client-1.5.5-dist \
  /nix/store/c4krlp4h0g6jj03siiffgkdzhgllrh89-homeassistant-test-august-2026.10.4 \
  /nix/store/f6cwaphrvdw7gaybnslsl80q637g65b6-homeassistant-test-script-2026.10.4 \
  /nix/store/4ivpfzk7qj7k84gps9f1wh3w2vcxrapn-homeassistant-test-loqed-2026.10.4 \
  /nix/store/d2qyc4yppa50jnw0aswrjcz2w5zabbsr-homeassistant-test-owntracks-2026.10.4 \
  /nix/store/84v29zr3l4445v8i41ggzkv2xwk44nm6-homeassistant-test-overseerr-2026.10.4 \
  /nix/store/jlp75mqrmm2fspyc3ybva7shrq0asbfw-homeassistant-test-rachio-2026.10.4 \
  /nix/store/b4hzal45jzsqrr1nrm1fb4ia94798pj7-python3.14-matter-python-client-1.5.5 \
  /nix/store/lzd97axhb2l4cy0i53fih7fy612brfpf-homeassistant-test-plaato-2026.10.4 \
  /nix/store/31czhr4mgvnccmwmx33g3hq9h5v2hp58-homeassistant-test-google_assistant-2026.10.4 \
  /nix/store/00sxr7wl615qwr0s28x3qllj4xq4m5ys-homeassistant-test-alexa-2026.10.4 \
  /nix/store/9ywv5abdkshk5gah022k5zhsp4m46rkd-homeassistant-test-netatmo-2026.10.4 \
  /nix/store/vqqpjnfdcnbvvkn930prcfk4xhx1yny9-homeassistant-test-automation-2026.10.4 \
  /nix/store/jz00fg4xanj39c34l6sk2f4q2g0ah416-homeassistant-test-cloud-2026.10.4 \
  /nix/store/db7h69nvabab6q3g3iyy3gadarhv3x96-homeassistant-test-onedrive_for_business-2026.10.4 \
  /nix/store/4cwzh5s27vi2bk4xbjdqdibmym5jx5k1-homeassistant-test-yale-2026.10.4 \
  /nix/store/cq5gsl0nvk95imrmnjqpa0vapgn8i826-homeassistant-test-http-2026.10.4 \
  /nix/store/sx5gx9dwl1hyp47xgn7dxby8kq3vbv21-homeassistant-test-default_config-2026.10.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.matter

  :white_check_mark: 28 packages built:

- python313Packages.matter-python-client
- python314Packages.matter-python-client
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.alexa
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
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
- tests.home-assistant-components.august
- tests.home-assistant-components.yolink
- tests.home-assistant-components.default_config
- tests.home-assistant-components.yale

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.matter

  :white_check_mark: 28 packages built:

- python314Packages.matter-python-client
- python313Packages.matter-python-client
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.alexa
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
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
