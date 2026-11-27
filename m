From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywaze: 1.2.5 -> 1.2.6
Date: Fri, 27 Nov 2026 22:21:17 +0000
Message-ID: <594335.c7229256800@nixpkgs.nixlore.dev>
In-Reply-To: <594335@nixpkgs.nixlore.dev>
References: <594335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594335#issuecomment-7229256800
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594335`
Commit: [`a0ccf0524901f52a4345a003f08d7de953a38947`](https://github.com/NixOS/nixpkgs/commit/a0ccf0524901f52a4345a003f08d7de953a38947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0ccf0524901f52a4345a003f08d7de953a38947..pull/594335/head))
Merge: [`816c94df962a2d9a0e92c8854ec1e978631d86d0`](https://github.com/NixOS/nixpkgs/commit/816c94df962a2d9a0e92c8854ec1e978631d86d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075525666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grbb0bk31sb4gwslnl4j93zs8zm4gmd0-homeassistant-test-waze_travel_time-2026.11.3 \
  /nix/store/9flbrfz7ndckwgh029paln1k63kaxsya-python3.13-pywaze-1.2.6-dist \
  /nix/store/5l1bfnc03z3vl1i61b3x73kgwg274k62-python3.14-pywaze-1.2.6-dist \
  /nix/store/qz5vwhcksfzz047mls0a942aqnf9qkfm-python3.13-pywaze-1.2.6 \
  /nix/store/x8saakd3lvp24qxma7dlgrljz4l9js45-python3.14-pywaze-1.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mrps2vccimbf2bwxcimaq319xr0s1vhw-python3.14-pywaze-1.2.6-dist \
  /nix/store/jp468ilgx02jy3x6jcdb5sff3dpgnc7c-python3.14-pywaze-1.2.6 \
  /nix/store/2nw73aalvd5m8j24355bdx5q8g7ksfah-python3.13-pywaze-1.2.6 \
  /nix/store/5q5g0827yq101yh3kswhw0693rv51cb6-python3.13-pywaze-1.2.6-dist \
  /nix/store/754y4z7qshp0kibby0jcr16lb40h97j5-homeassistant-test-waze_travel_time-2026.11.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xn48s906ddl26yngl31fqcq7w6kjn5v-python3.14-pywaze-1.2.6 \
  /nix/store/1x6d740h3m15ncdjpp6mp9v583xhcy1j-python3.13-pywaze-1.2.6-dist \
  /nix/store/nd4h7bn5xck8x6c6d01h5x46jnwks0vh-python3.13-pywaze-1.2.6 \
  /nix/store/01yvr5479agfzfia4dzchdcxz9pm5xw4-python3.14-pywaze-1.2.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pywaze
- python314Packages.pywaze
- tests.home-assistant-components.waze_travel_time

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pywaze
- python313Packages.pywaze
- tests.home-assistant-components.waze_travel_time

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pywaze
- python314Packages.pywaze
