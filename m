From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 4.9.0 -> 4.9.2
Date: Tue, 24 Nov 2026 21:42:52 +0000
Message-ID: <592511.c7145291977@nixpkgs.nixlore.dev>
In-Reply-To: <592511@nixpkgs.nixlore.dev>
References: <592511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592511#issuecomment-7145291977
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592511`
Commit: [`1453ae9aa1f5d6019cc24be24cd3226d24948d7f`](https://github.com/NixOS/nixpkgs/commit/1453ae9aa1f5d6019cc24be24cd3226d24948d7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1453ae9aa1f5d6019cc24be24cd3226d24948d7f..pull/592511/head))
Merge: [`125c79f6c17f1904c96ace21e965ccc2b6d17335`](https://github.com/NixOS/nixpkgs/commit/125c79f6c17f1904c96ace21e965ccc2b6d17335)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45491116010/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n85q166mysrmv3w6grgzn33mbqqjfhp-python3.13-aiohue-4.9.2 \
  /nix/store/ngsvq6q06rbbfkaqfbrcjpz5wi0209hx-python3.14-blakeblackshear-frigate-5.15.7 \
  /nix/store/hw5gz6ifpssiga6mr8f64sv18nkl79gm-python3.14-pymitsubishi-mitsubishi-0.6.1 \
  /nix/store/bdn4q61wja52yks2b9p9g9d5slkkk9rm-homeassistant-2026.11.3 \
  /nix/store/bj23c5y9jg6i537hcwcbm6j75rbgq49b-python3.14-bvweerd-simple_pid_controller-1.6.3 \
  /nix/store/lladdnl8wd4sg7kilrjkm0h380z3hvb0-python3.14-OpenDisplay-opendisplay-3.2.0 \
  /nix/store/6l90zlwrvrdmj0xrbsqyzygw5vbjfzka-python3.14-solentlabs-cable_modem_monitor-3.14.1 \
  /nix/store/yn24r515q814ni32xikz5j3wk8a3izh8-python3.14-BottlecapDave-octopus_energy-19.3.0 \
  /nix/store/bisln788j201vxln127qabqhw32dv0if-python3.14-amitfin-oref_alert-7.1.1 \
  /nix/store/xig37vq7ni03b4gkj50qlkwsyrlbmvac-python3.14-dermotduffy-hass_web_proxy-0.0.3 \
  /nix/store/1hhgqp62cj3rzvq616ixcgx5hvwh1d2n-python3.14-iMicknl-nest_protect-0.5.0 \
  /nix/store/j02r93v8pwccr4yjhm3rn2gip917klgd-python3.14-mrk-its-blitzortung-1.9.0 \
  /nix/store/y08ysr8qzp7f4h95r0araimfg3pbkj9g-python3.14-aiohue-4.9.2-dist \
  /nix/store/0rhx7zifsqi0xdq770kwrw37n922jjrd-python3.14-mampfes-waste_collection_schedule-2.36.0 \
  /nix/store/laq66nkm73jyq5sszydyfymi6cyz169d-python3.14-mtheli-philips_sonicare_ble-0.35.0 \
  /nix/store/mxcv5i07sz0pdb7k8j90dwy9a2yfrxny-python3.14-mill1000-midea_ac-2026.11.0 \
  /nix/store/dd9ydf0yp501mvgzhxh210yx56fyg0qj-python3.14-Pirate-Weather-pirateweather-1.9.5 \
  /nix/store/hjxix9xm1sy3c9fmn2c7inj3r72vvzcj-python3.14-bcpearce-gtfs_realtime-0.4.11 \
  /nix/store/r9il7hgkfzyh8r9c1bjiasgy4fycmz77-python3.14-christaangoossens-auth_oidc-1.2.1 \
  /nix/store/prv10k4wb6mycvy1g7ycvy6f14a4bg8g-python3.14-stephan192-hochwasserportal-1.0.11 \
  /nix/store/pbr5ghkincw0rh21r894kbccx1xs22c8-python3.14-luuquangvu-blueprints_updater-2.18.0 \
  /nix/store/dig8jf1g5pl1is1y8s9zhjxwqcvvqqsi-python3.14-olen-openplantbook-1.8.0 \
  /nix/store/dk5acywia7y9fhjb77rdmqwsga9227p9-python3.14-AlexandrErohin-flightradar24-2.6.0 \
  /nix/store/s68z62i0hy3azkdcs5ksz10fi3xsk220-python3.14-vtherm-api-0.10.0 \
  /nix/store/dgpmayrfqdd3gqbb3bb2jh06acjci7zg-homeassistant-test-hue-2026.11.3 \
  /nix/store/3s7r64x6h4pmicf9dr1y9k4cx25rqx3p-python3.14-Pho3niX90-solis_modbus-4.5.0 \
  /nix/store/7n3x1n7ynxradm5kiclzh56hkks76q94-python3.14-marcolivierarsenault-moonraker-1.14.0 \
  /nix/store/1w9difpdbhcbadmysrf1npqv66abkmp8-homeassistant-2026.11.3-dist \
  /nix/store/ff46ipc8dii2qwq1zfs1cjr09j16l4lb-python3.14-jmcollin78-versatile_thermostat-10.6.5 \
  /nix/store/q2jla1gcj12843rq5xa1l0y72xmb6ik4-python3.14-danielcherubini-elegoo_printer-2.15.0 \
  /nix/store/wrfwbbs8g60aiag19ik2r7vprwvapn71-python3.14-AN3Orik-systemair-1.0.37 \
  /nix/store/shlzh3grd23452w9xn2jkg5k42785vd2-python3.14-skye-harris-llm_intents-1.12.0 \
  /nix/store/1c4pxg0xq3pk5ljrzw48563phwdgg9ar-python3.14-vtherm-api-0.10.0-dist \
  /nix/store/r2ja50jv4ffljzwnndc4vcnbzymqjwmk-python3.14-Sese-Schneider-cover_time_based-4.15.0 \
  /nix/store/hacsjkkphsfk5hm35ybr25byrvz5bbis-python3.14-IATkachenko-sleep_as_android_mqtt-3.0.2 \
  /nix/store/hrj42qhr4d5gpx8xpblx0ndid31kj59h-python3.14-frenck-spook-5.11.1 \
  /nix/store/zfqddnw4dgsx1im07gmll6wfz6rjy7ri-python3.14-aiohue-4.9.2 \
  /nix/store/3iann8rdqg7zhqfqzyn6xa3s0nigrq7h-python3.13-aiohue-4.9.2-dist \
  /nix/store/303r6mvlfyvpjwwwa0p0zr5qdih2graz-python3.14-JeffSteinbok-dreo-1.11.2 \
  /nix/store/1qgm2i1yzc0b0qvz1kymdhwa5v0hn9v8-python3.14-olen-plant-2026.11.2 \
  /nix/store/09qvdcw7dzff9cm1jmq8vwd1v6v5yafl-python3.14-anker-charging-anker_solix_official-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3c5p16v8wc7l73p502zpwr6rj1kdqc8a-homeassistant-test-hue-2026.11.3 \
  /nix/store/q7ixx1919brjmryfjaaiabq0knpfnr7l-python3.14-jmcollin78-versatile_thermostat-10.6.5 \
  /nix/store/rq6bwdz6l9gvq65l135b2bh35r2979l5-python3.14-olen-plant-2026.11.2 \
  /nix/store/i3acchvk1d0d4x9559sr70nkbd4n3vjk-python3.14-aiohue-4.9.2 \
  /nix/store/b707xkfq4gy1b2481x2hidxvhq74wvmq-python3.14-luuquangvu-blueprints_updater-2.18.0 \
  /nix/store/hqd91f3zmclpm69dlvwxvs9ma43b52wn-python3.14-danielcherubini-elegoo_printer-2.15.0 \
  /nix/store/s4jrkqjrgysmqfmsjyx1gh5dg7hixzpc-python3.14-mampfes-waste_collection_schedule-2.36.0 \
  /nix/store/as1g89ci70wy4z81r3anni0sw71k8731-homeassistant-2026.11.3-dist \
  /nix/store/mpkb2yscppiq2pslwala7adisdik951c-python3.14-skye-harris-llm_intents-1.12.0 \
  /nix/store/k86lxkxlm4wbq6i5m5n9j6360jd1lyv0-python3.14-vtherm-api-0.10.0 \
  /nix/store/p09ywf0j2czs9zip5bygmwiaxd9bpnw6-python3.14-bcpearce-gtfs_realtime-0.4.11 \
  /nix/store/0rlrndg98rvs1h29p77hmcibszsbvvnn-python3.14-mrk-its-blitzortung-1.9.0 \
  /nix/store/lk6d5n2ffdfswhmclbdhgaz3skzfjcry-python3.13-aiohue-4.9.2 \
  /nix/store/aq1ikfndww516adll0l68b0p0cr5c6m1-python3.14-mbillow-localthings-0.37.0 \
  /nix/store/dhprfr336fhmc6dd034jj96gdjb41ghl-python3.13-aiohue-4.9.2-dist \
  /nix/store/152s3nj5x79bi69zkkgbfizv771463sk-python3.14-christaangoossens-auth_oidc-1.2.1 \
  /nix/store/19ggfld8xnn9j9ixpkhwyk33q7j5psx0-python3.14-mtheli-philips_sonicare_ble-0.35.0 \
  /nix/store/flp876316yiir6dssbvf4wl1bsi8b5ak-python3.14-AlexandrErohin-flightradar24-2.6.0 \
  /nix/store/5k5j59v4lvy227x7saxzwfgpw7vfa1gy-python3.14-Pho3niX90-solis_modbus-4.5.0 \
  /nix/store/r7vp0d4md6fs23x0fl6dp7pjxbjsfh59-python3.14-BottlecapDave-octopus_energy-19.3.0 \
  /nix/store/w86w30zrf1cy8v4bp6rp914vic1gb4l9-python3.14-vtherm-api-0.10.0-dist \
  /nix/store/nr5hw3wlvm1cz68dv97zqwzsng3dqy2z-python3.14-IATkachenko-sleep_as_android_mqtt-3.0.2 \
  /nix/store/gvjl3ydzmqkn5brkc7kws74kmldrsbl8-python3.14-Sese-Schneider-cover_time_based-4.15.0 \
  /nix/store/v1wsb1b0xpcz2z7ds6b9rg98m64vl35x-python3.14-OpenDisplay-opendisplay-3.2.0 \
  /nix/store/8822qxk581iis9bj4vdgmc38i65dbg70-python3.14-blakeblackshear-frigate-5.15.7 \
  /nix/store/wjdi32manb0iad93dkcchbv00r0qnl3h-python3.14-Pirate-Weather-pirateweather-1.9.5 \
  /nix/store/p2w13r94zhpg78pmsg3zhaysig7r6bx2-python3.14-solentlabs-cable_modem_monitor-3.14.1 \
  /nix/store/ygh1npfqbdpw4awzypsandmngr2jjs0x-python3.14-anker-charging-anker_solix_official-1.5.1 \
  /nix/store/dcgw16zqq4jg14w4bizq00ifagzwmggf-python3.14-dermotduffy-hass_web_proxy-0.0.3 \
  /nix/store/dixl1ymb0ndik80h1cd9if27vrgbsiyg-python3.14-SukramJ-homematicip_local-2.12.3 \
  /nix/store/2f50wqd549cn7d8kvn3j51djzh282bj1-python3.14-AN3Orik-systemair-1.0.37 \
  /nix/store/9cyd60nzwy5saz3d1hjynlwl9v3na88b-python3.14-bvweerd-simple_pid_controller-1.6.3 \
  /nix/store/yjgjnd5hdnyia46v1qahbbimd5sdbngk-python3.14-mill1000-midea_ac-2026.11.0 \
  /nix/store/4aqqilbw7qj6xl9sayvpkdcangbf61yi-homeassistant-2026.11.3 \
  /nix/store/8xgky0wfzg6f8fd4svaxbxz73z63zw48-python3.14-iMicknl-nest_protect-0.5.0 \
  /nix/store/i778ccd9mks30qla3p4hfx3sfji8ccbw-python3.14-stephan192-hochwasserportal-1.0.11 \
  /nix/store/c3pafprxrgikdbdcnkpyiwdxzfz56ixc-python3.14-amitfin-oref_alert-7.1.1 \
  /nix/store/wv56p80dddin1llzhcm2lvxwb1bnhqd0-python3.14-marcolivierarsenault-moonraker-1.14.0 \
  /nix/store/j4z4ac32zplamh60y52y5mbq2k9wy2gb-python3.14-pymitsubishi-mitsubishi-0.6.1 \
  /nix/store/63kd7hq5s03y38z1wpnn5gl0wdn3lbd5-python3.14-olen-openplantbook-1.8.0 \
  /nix/store/27s4x87v10jh4381pdz91y37lak3nny8-python3.14-frenck-spook-5.11.1 \
  /nix/store/w19kqp9dxwszdjbjah0syvcycfr3fk8q-python3.14-aiohue-4.9.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqgdkwadkw6pyxxyj1vlpr485080clvl-python3.13-aiohue-4.9.2 \
  /nix/store/c8nm14izld80zx22la8zx2x4idk2rj9l-python3.14-aiohue-4.9.2 \
  /nix/store/fk4130152kjlgxrmlnbcpaj1ixyzk0ms-python3.13-aiohue-4.9.2-dist \
  /nix/store/99w0zn8s62l3n4cxxl7w00yg5x0x4rx1-python3.14-aiohue-4.9.2-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- home-assistant-custom-components.hcl_lighting
- home-assistant-custom-components.localthings
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station

  :white_check_mark: 37 packages built:

- home-assistant
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.anker_solix_official
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.dreo
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.philips-sonicare-ble
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.spook
- home-assistant-custom-components.systemair
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.solis_modbus
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.flightradar24
- python314Packages.vtherm-api
- tests.home-assistant-components.hue
- python314Packages.aiohue
- python313Packages.aiohue

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.hcl_lighting
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station

  :white_check_mark: 38 packages built:

- home-assistant
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.anker_solix_official
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.nest_protect
- home-assistant-custom-components.localthings
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.philips-sonicare-ble
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.solis_modbus
- home-assistant-custom-components.spook
- home-assistant-custom-components.systemair
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.flightradar24
- home-assistant-custom-components.waste_collection_schedule
- python314Packages.vtherm-api
- tests.home-assistant-components.hue
- python314Packages.aiohue
- python313Packages.aiohue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aiohue
- python314Packages.aiohue
