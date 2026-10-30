From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.victron-mqtt: 2026.10.3 -> 2026.11.5
Date: Fri, 30 Oct 2026 17:27:17 +0000
Message-ID: <570568.c6529053657@nixpkgs.nixlore.dev>
In-Reply-To: <570568@nixpkgs.nixlore.dev>
References: <570568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570568#issuecomment-6529053657
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570568`
Commit: [`3ed01f4ce0a8c42eed252670d3b43e149e7edf8c`](https://github.com/NixOS/nixpkgs/commit/3ed01f4ce0a8c42eed252670d3b43e149e7edf8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ed01f4ce0a8c42eed252670d3b43e149e7edf8c..pull/570568/head))
Merge: [`03b3031c32edc7f5c1ae83b2da24512a1f1255c3`](https://github.com/NixOS/nixpkgs/commit/03b3031c32edc7f5c1ae83b2da24512a1f1255c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41098071864/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bahlgji7rn5y7jqiwfkha6l82byyndyw-homeassistant-test-victron_remote_monitoring-2026.10.4 \
  /nix/store/dnp517xkxmgaj6kyngd5g4rn1w9r8g1k-python3.13-victron-vrm-0.1.14-dist \
  /nix/store/z9ng1f4rrls6pm9l3rc085xnlbpc7bj7-python3.14-victron-vrm-0.1.14 \
  /nix/store/jb4cw0z95pjy5xqvysyrcdpzfawbn238-python3.13-victron-mqtt-2026.10.3-dist \
  /nix/store/h6i9dv2h8mynf80jl299xqrg02rfknbk-python3.13-victron-vrm-0.1.14 \
  /nix/store/94k4lm3s2a4mf1s9mlqyfwmg3nh8y42z-python3.14-victron-vrm-0.1.14-dist \
  /nix/store/rnp5nsh34rnj826q5lwqr272i7jni8d4-python3.14-victron-mqtt-2026.10.3 \
  /nix/store/0wvh8w3dnm460c6ychh5sw690gqly63g-python3.14-victron-mqtt-2026.10.3-dist \
  /nix/store/k8h0gd9picxbqqs7i5rqd2dvwh7lnmxl-python3.13-victron-mqtt-2026.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnl5bffmwp76gmggwq7n1pw7xkamls33-python3.13-victron-mqtt-2026.10.3-dist \
  /nix/store/pk19s4j1mmqp7gngygvb1cf1ycq5ndlr-python3.14-victron-vrm-0.1.14 \
  /nix/store/s41z14yf17amxc5w91g5l98hc7i1fnbz-python3.14-victron-vrm-0.1.14-dist \
  /nix/store/8lzxl9ny8i2za9gdlykgdfvj0x5xigih-python3.13-victron-vrm-0.1.14-dist \
  /nix/store/ssvwc8jmraw2jv98zxrmyikjvzljn3b0-python3.14-victron-mqtt-2026.10.3 \
  /nix/store/zjn5mv9l0kfjkb6cq7fr5i4b7vk0mccm-homeassistant-test-victron_remote_monitoring-2026.10.4 \
  /nix/store/m1ws74mswf936z28szhrd7kbxl2npla2-python3.13-victron-vrm-0.1.14 \
  /nix/store/yzb7hdplwwrh9rj8vdvhh0yvzv812dpc-python3.14-victron-mqtt-2026.10.3-dist \
  /nix/store/z05bkqr27jrd6fdybsf623b0n6w2svjy-python3.13-victron-mqtt-2026.10.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4cjhqnfh2h2cbrxkry56ss1j9l17y07-python3.13-victron-vrm-0.1.14 \
  /nix/store/6k268qkdsbbahlk0vcwaiqhhm27j2g3k-python3.13-victron-mqtt-2026.10.3-dist \
  /nix/store/1y6nmy9jdfz2c6rvdvqv6a1yv91zp0y1-python3.14-victron-mqtt-2026.10.3 \
  /nix/store/aqhabyqw22s9d59xj4d73jhig7jbd9mi-python3.14-victron-vrm-0.1.14 \
  /nix/store/dv4508mdlcydm1h0lqbrqcqp4p11ffi6-python3.14-victron-mqtt-2026.10.3-dist \
  /nix/store/4cndnxps8zbc6pc4m68rsl756wbniwg5-python3.13-victron-vrm-0.1.14-dist \
  /nix/store/r2d2h0v7nv7fywni2jk2jpycq33xkf1z-python3.14-victron-vrm-0.1.14-dist \
  /nix/store/chigw0lw720xgxvs77q6w0r9a8lmgxi8-python3.13-victron-mqtt-2026.10.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.victron_gx

  :white_check_mark: 5 packages built:

- python313Packages.victron-mqtt
- python313Packages.victron-vrm
- python314Packages.victron-mqtt
- python314Packages.victron-vrm
- tests.home-assistant-components.victron_remote_monitoring

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.victron_gx

  :white_check_mark: 5 packages built:

- python313Packages.victron-mqtt
- python313Packages.victron-vrm
- python314Packages.victron-mqtt
- python314Packages.victron-vrm
- tests.home-assistant-components.victron_remote_monitoring

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.victron-mqtt
- python313Packages.victron-vrm
- python314Packages.victron-mqtt
- python314Packages.victron-vrm
