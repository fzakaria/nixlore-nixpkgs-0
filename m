From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 1.6.0 -> 1.6.1
Date: Sat, 05 Dec 2026 11:11:22 +0000
Message-ID: <597810.c7436997758@nixpkgs.nixlore.dev>
In-Reply-To: <597810@nixpkgs.nixlore.dev>
References: <597810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597810#issuecomment-7436997758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 597810`
Commit: [`04b1f0c244e496f391c1d07edfbe4454421ebaa6`](https://github.com/NixOS/nixpkgs/commit/04b1f0c244e496f391c1d07edfbe4454421ebaa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04b1f0c244e496f391c1d07edfbe4454421ebaa6..pull/597810/head))
Merge: [`555d141e3c00331fa60b29a193158b4be9c94408`](https://github.com/NixOS/nixpkgs/commit/555d141e3c00331fa60b29a193158b4be9c94408)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47512488718/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5d2cgk9wib9xzw34hrmmiph273zc27g-python3.14-matter-python-client-1.6.1 \
  /nix/store/gjb3j53q3lkr9vnvlfpj1qznwpbj7iav-homeassistant-test-abrp-2026.11.3 \
  /nix/store/agb5a9d6m8j9zr1n2sfrw92i02n2zyq5-python3.13-matter-python-client-1.6.1 \
  /nix/store/5cvln8p5j1aq3n14f42s1a02l9ic6gkj-homeassistant-test-matter-2026.11.3 \
  /nix/store/32k4x2fxjjc5z3dav616ajxlvb8vcxzg-homeassistant-test-yale-2026.11.3 \
  /nix/store/xvvznq3flhskaqcxb3ypnh5pndp1ai6h-homeassistant-test-monzo-2026.11.3 \
  /nix/store/pww1krwba90iwd94hi4nzl2zb9lrf67l-homeassistant-test-mobile_app-2026.11.3 \
  /nix/store/82r8jqifawsznswwmzddlld4zjvf2y3k-homeassistant-test-alexa-2026.11.3 \
  /nix/store/1jwvbfgna4la2x6ifc3xi0yqw344v5xv-homeassistant-test-automation-2026.11.3 \
  /nix/store/kd650m76fm795w221smj8gknyyc4srly-homeassistant-test-plaato-2026.11.3 \
  /nix/store/r0wm47qbi1nkj8g8pgdy7j22fnc9kj1r-python3.14-matter-python-client-1.6.1-dist \
  /nix/store/aypqbi04mgl5c5aiqnk45bh4fxr3ck30-homeassistant-test-withings-2026.11.3 \
  /nix/store/a2k4qnq382nnb35vzwjxk5w3pk02zp6g-homeassistant-test-rachio-2026.11.3 \
  /nix/store/7cargphrgvwz7ybwab8ishfinwis5f7c-homeassistant-test-http-2026.11.3 \
  /nix/store/5mr6sgxcvzami2cbha2mhdn48yynj5pf-homeassistant-test-yolink-2026.11.3 \
  /nix/store/j807ylyrcphxpvw8nd9iibggbk0s53mn-homeassistant-test-watts-2026.11.3 \
  /nix/store/ni3bl2qfcni4gd9x455lmsk41k1kmamg-homeassistant-test-overseerr-2026.11.3 \
  /nix/store/dz34wi5r16j2kvm6rn3973ncgrj0s71n-homeassistant-test-august-2026.11.3 \
  /nix/store/g41fych9yd634yik766f3fn3jic2yk0s-python3.13-matter-python-client-1.6.1-dist \
  /nix/store/1wv0hx2i1fgjz7y8vfg0bj3zvkl58qqp-homeassistant-test-google_assistant-2026.11.3 \
  /nix/store/w66lgj9zi0byjhfn522ij5p1qipy6vyj-homeassistant-test-onedrive_for_business-2026.11.3 \
  /nix/store/iqszjnv3890gwxgc4870djvpa2b7abz6-homeassistant-test-owntracks-2026.11.3 \
  /nix/store/ysh55zihhqfwdlgpwyjnwsvqwq395f4y-homeassistant-test-toon-2026.11.3 \
  /nix/store/p3y5shv76rdnmjlzlys7a7nzlap6mxgf-homeassistant-test-default_config-2026.11.3 \
  /nix/store/p3k3gdlfjnrk6i3zl4fxlry6hj9jgbra-homeassistant-test-script-2026.11.3 \
  /nix/store/q0fbziycqy4aasrsn4i9x4cw3f9kjxg0-homeassistant-test-switchbot_cloud-2026.11.3 \
  /nix/store/649gipcavx3ivp6jhqyacqj8siqi0mzy-homeassistant-test-loqed-2026.11.3 \
  /nix/store/lscw79w22j0a8xsjyvcr8a8ssg2d2qyk-homeassistant-test-netatmo-2026.11.3 \
  /nix/store/ya6s0p8wd0n9n0m2m9k940lfb4hbva37-homeassistant-test-miele-2026.11.3 \
  /nix/store/svafsbi82hwjfh9l5gxzfz7whbnd7f3h-homeassistant-test-cast-2026.11.3
```
---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.cloud
- tests.home-assistant-components.onedrive

  :white_check_mark: 28 packages built:

- python314Packages.matter-python-client
- python313Packages.matter-python-client
- tests.home-assistant-components.abrp
- tests.home-assistant-components.automation
- tests.home-assistant-components.alexa
- tests.home-assistant-components.august
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.default_config
- tests.home-assistant-components.loqed
- tests.home-assistant-components.http
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.cast
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.matter
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink
- tests.home-assistant-components.plaato
- tests.home-assistant-components.withings
