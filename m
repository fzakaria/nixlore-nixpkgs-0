From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.victron-mqtt: 2026.10.3 -> 2026.11.5
Date: Wed, 21 Oct 2026 07:23:47 +0000
Message-ID: <570568.c6310465143@nixpkgs.nixlore.dev>
In-Reply-To: <570568@nixpkgs.nixlore.dev>
References: <570568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570568#issuecomment-6310465143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570568`
Commit: [`57f5e9fc55075996895e081f60cd5f6cf6cf3827`](https://github.com/NixOS/nixpkgs/commit/57f5e9fc55075996895e081f60cd5f6cf6cf3827) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57f5e9fc55075996895e081f60cd5f6cf6cf3827..pull/570568/head))
Merge: [`0b9445d844f502ca8c7b08a136f568010a7de506`](https://github.com/NixOS/nixpkgs/commit/0b9445d844f502ca8c7b08a136f568010a7de506)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39561023580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fr3rgnik1bg6b5xf56hn8gkka5261w4n-python3.13-victron-vrm-0.1.13-dist \
  /nix/store/1daq6mnqmy97az9v392hkigh40nwv1yf-python3.14-victron-vrm-0.1.13-dist \
  /nix/store/fav3wh1a8w107xcyi4wljnc7490s5p5i-homeassistant-test-victron_remote_monitoring-2026.10.2 \
  /nix/store/l6xbfzvvk4d88nmxhdpvdw8pz759s1fs-python3.13-victron-mqtt-2026.9.14-dist \
  /nix/store/yddfh52lxc0k1w9w4q9arifd80ik3cj5-python3.14-victron-mqtt-2026.9.14 \
  /nix/store/xj79lx3a6g40v5bkb0908wp17bfsv5iz-python3.13-victron-vrm-0.1.13 \
  /nix/store/rbfm29klbgw4xhcgg2fij7rjhphdfgzd-python3.13-victron-mqtt-2026.9.14 \
  /nix/store/3p67wb0daxwi2rd7lwf6ddjl74q1bh85-python3.14-victron-vrm-0.1.13 \
  /nix/store/7r57rwawp39v2sv51p4mpryg3a9xj0cv-python3.14-victron-mqtt-2026.9.14-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z493vnkw9y028iil6qq3dbdwkljr66ay-python3.14-victron-mqtt-2026.9.14-dist \
  /nix/store/fx5v0r020x4nclf4xyxa4182z3prv7qz-python3.14-victron-vrm-0.1.13 \
  /nix/store/j1fppqaxcvp5y2s42l32ysd4qy9pijjx-python3.13-victron-vrm-0.1.13-dist \
  /nix/store/9fm3vpyqf1rglz54p66wc8b70rvz63bw-python3.14-victron-vrm-0.1.13-dist \
  /nix/store/49jp8gfdmnqfcif2nriws5yv5zy2skwn-python3.13-victron-mqtt-2026.9.14 \
  /nix/store/8f5n0j95c35az2vpf8qzc6y09qiafp8b-python3.13-victron-vrm-0.1.13 \
  /nix/store/v9vda6ckcy3h7grlxjyq66xkjlmyd3z8-python3.14-victron-mqtt-2026.9.14 \
  /nix/store/lph145xfzyg3wri9maafbsakd9sl0vhh-homeassistant-test-victron_remote_monitoring-2026.10.2 \
  /nix/store/2k6f5jb7gf7197mknc7zw00saj6906hx-python3.13-victron-mqtt-2026.9.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0b98q9qf02cj18d16rmhf550ms9k3zm-python3.13-victron-vrm-0.1.13 \
  /nix/store/p3i328781ar1lvi3a3jgbwxyyygnd9kq-python3.13-victron-mqtt-2026.9.14-dist \
  /nix/store/qp38bwsq646zzdb7kx19v9dagh57nrki-python3.14-victron-mqtt-2026.9.14 \
  /nix/store/giah21w3wwxbzgqncnb0dq3kfr6h4yq5-python3.14-victron-vrm-0.1.13 \
  /nix/store/qi01vf03m7r317309yywng5qmafh4qg6-python3.14-victron-mqtt-2026.9.14-dist \
  /nix/store/h67l32pcql9dziv7q5x0mvkdbxzys5pg-python3.13-victron-vrm-0.1.13-dist \
  /nix/store/qx4qvmslvkld4sknq0indfzlrsc1nrdc-python3.14-victron-vrm-0.1.13-dist \
  /nix/store/68x31623p0qs5j6vj6nybfnq3q59kbsl-python3.13-victron-mqtt-2026.9.14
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
