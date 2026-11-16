From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zwave-js-server-python: 0.74.0 -> 0.75.0
Date: Mon, 16 Nov 2026 23:27:06 +0000
Message-ID: <588797.c6932506447@nixpkgs.nixlore.dev>
In-Reply-To: <588797@nixpkgs.nixlore.dev>
References: <588797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588797#issuecomment-6932506447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588797`
Commit: [`c95c259d0bf7252349e5ce7288b7e71c695f3274`](https://github.com/NixOS/nixpkgs/commit/c95c259d0bf7252349e5ce7288b7e71c695f3274) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c95c259d0bf7252349e5ce7288b7e71c695f3274..pull/588797/head))
Merge: [`0b87c2734e8d587464bdf5154a83a16b5b1abb56`](https://github.com/NixOS/nixpkgs/commit/0b87c2734e8d587464bdf5154a83a16b5b1abb56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43977949673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0a92wprrmci57a2jpc507pf6rv064p34-python3.14-zwave-js-server-python-0.75.0-dist \
  /nix/store/9q5jsxhcyqmbsyziw5y4nfm7vs2czzzr-python3.13-zwave-js-server-python-0.75.0-dist \
  /nix/store/wib2ifyz83wimph6das2anp6p5kgd617-homeassistant-test-zwave_js-2026.11.1 \
  /nix/store/vnz6iygyfvz5kyiiynrhwhsbs39j06x9-python3.14-zwave-js-server-python-0.75.0 \
  /nix/store/5q4m1jz68786hsdazpzddfg4aimvinzm-python3.13-zwave-js-server-python-0.75.0 \
  /nix/store/6fgpn7i2gb5v8dc6dkmlqyvbg7hh6gl1-homeassistant-test-esphome-2026.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rv1bk78gl1cq4ci6y57hq2h537vix6w1-homeassistant-test-esphome-2026.11.1 \
  /nix/store/rvjv48ksq8sxypyx8d0nvwsmabbfz0pi-python3.13-zwave-js-server-python-0.75.0-dist \
  /nix/store/m7mibndp0pgmj2rgbp93la94ifjsbadd-python3.14-zwave-js-server-python-0.75.0-dist \
  /nix/store/477znj6kld3kin7xdjr869j0r3bqdzvm-python3.14-zwave-js-server-python-0.75.0 \
  /nix/store/pisn3yiibhwrp7v3al7mgkqv9fs69yzr-homeassistant-test-zwave_js-2026.11.1 \
  /nix/store/nr4qkmm4biisaldpdk1s28k6zfwq579c-python3.13-zwave-js-server-python-0.75.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg9c5mzkiif9z33bjnq4j4fqvrrhrs71-python3.14-zwave-js-server-python-0.75.0-dist \
  /nix/store/di7rwzl591v4a4fhz1ch3n1s15zlppg5-python3.13-zwave-js-server-python-0.75.0-dist \
  /nix/store/y6538f0mhlcy2wkkngqvcxqgbj5aiiwm-python3.14-zwave-js-server-python-0.75.0 \
  /nix/store/cf518bkhvbwb8kk8qizn3dza31p82wf8-python3.13-zwave-js-server-python-0.75.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.zwave-js-server-python
- python314Packages.zwave-js-server-python
- tests.home-assistant-components.esphome
- tests.home-assistant-components.zwave_js

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.zwave-js-server-python
- python313Packages.zwave-js-server-python
- tests.home-assistant-components.zwave_js
- tests.home-assistant-components.esphome

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.zwave-js-server-python
- python314Packages.zwave-js-server-python
