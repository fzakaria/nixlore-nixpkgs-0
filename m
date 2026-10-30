From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tesla-fleet-api: 1.18.1 -> 1.20.0
Date: Fri, 30 Oct 2026 05:44:01 +0000
Message-ID: <580568.c6515922058@nixpkgs.nixlore.dev>
In-Reply-To: <580568@nixpkgs.nixlore.dev>
References: <580568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580568#issuecomment-6515922058
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580568`
Commit: [`fb46abcb1abdc7c0e87f872bc5b13f10f0ca6d41`](https://github.com/NixOS/nixpkgs/commit/fb46abcb1abdc7c0e87f872bc5b13f10f0ca6d41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb46abcb1abdc7c0e87f872bc5b13f10f0ca6d41..pull/580568/head))
Merge: [`51883168bfbb0fab57befa72f975be6e063e62bd`](https://github.com/NixOS/nixpkgs/commit/51883168bfbb0fab57befa72f975be6e063e62bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009158666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xm3ywyz2dlyagvbamxkn1vynmh5sf53k-homeassistant-test-tessie-2026.10.4 \
  /nix/store/5irf4wflprlckwvxzw7yxzanfsnjq49d-python3.14-tesla-fleet-api-1.20.0-dist \
  /nix/store/gdynmpcnnxk7937c8vc01av6qphci5zh-homeassistant-test-tesla_fleet-2026.10.4 \
  /nix/store/c8hf8dn89q46ir17w5slnmh87d1j4ghh-python3.13-tesla-fleet-api-1.20.0 \
  /nix/store/pnli0jbzyiapf9sasa07lx1bgl8s9i9k-python3.13-tesla-fleet-api-1.20.0-dist \
  /nix/store/k0f7k2gd8h7jmf0daa4gb2d56p8m3pm8-python3.14-tesla-fleet-api-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hmd625jfvxcbaglb06hcqjkbbv7b5nm-homeassistant-test-tesla_fleet-2026.10.4 \
  /nix/store/v29d84yv3n78956ihfhhspv6frqbkfg4-python3.14-tesla-fleet-api-1.20.0-dist \
  /nix/store/ynnal6wvsv0k2hkankdwgnchkrwv2gdz-homeassistant-test-tessie-2026.10.4 \
  /nix/store/8fm3d0gk3481rcrzg00x2jjbya1ynr19-python3.13-tesla-fleet-api-1.20.0-dist \
  /nix/store/vx89d7rjvy6xqqrdcgd3imha2vmk64jx-python3.14-tesla-fleet-api-1.20.0 \
  /nix/store/3l6cbi0jasrrnd6bn5k7il467psjhlfn-python3.13-tesla-fleet-api-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w8h1y0jg5x6nnh8n11wlc3gkqgqixx3v-python3.14-tesla-fleet-api-1.20.0-dist \
  /nix/store/k9ry063if92zwjsip34b09nkyyx6bjgi-python3.13-tesla-fleet-api-1.20.0 \
  /nix/store/q0qqbcvpzsr6xgvw2gnvn3k1p3m5ms93-python3.13-tesla-fleet-api-1.20.0-dist \
  /nix/store/j0mwdbg3dli5kss7p7sr56p4m7ccp5l1-python3.14-tesla-fleet-api-1.20.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 4 packages built:

- python314Packages.tesla-fleet-api
- python313Packages.tesla-fleet-api
- tests.home-assistant-components.tesla_fleet
- tests.home-assistant-components.tessie

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.teslemetry

  :white_check_mark: 4 packages built:

- python313Packages.tesla-fleet-api
- python314Packages.tesla-fleet-api
- tests.home-assistant-components.tesla_fleet
- tests.home-assistant-components.tessie

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tesla-fleet-api
- python314Packages.tesla-fleet-api
