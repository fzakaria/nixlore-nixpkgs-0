From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-readers-weather: 0.6.0 -> 0.7.0
Date: Sat, 21 Nov 2026 22:29:05 +0000
Message-ID: <591241.c7070213019@nixpkgs.nixlore.dev>
In-Reply-To: <591241@nixpkgs.nixlore.dev>
References: <591241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591241#issuecomment-7070213019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591241`
Commit: [`b2111d0b01ed9eea5cf81adf0ef3211eb40f92fc`](https://github.com/NixOS/nixpkgs/commit/b2111d0b01ed9eea5cf81adf0ef3211eb40f92fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2111d0b01ed9eea5cf81adf0ef3211eb40f92fc..pull/591241/head))
Merge: [`4eeeb6791f79328c00242a0d27f085145792f83e`](https://github.com/NixOS/nixpkgs/commit/4eeeb6791f79328c00242a0d27f085145792f83e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956354827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr419qp915rw5rlj9d1xld747x9sa8kx-python3.13-llama-index-readers-weather-0.7.0 \
  /nix/store/n6x5z269aq55i2px672inysvk712slhz-python3.14-llama-index-readers-weather-0.7.0-dist \
  /nix/store/a192c8nzg5zszb3csf1f5g11ga66rv28-python3.14-llama-index-readers-weather-0.7.0 \
  /nix/store/n8b9fs8j2kag9kjhqxwpz0ahsdlz61a0-python3.13-llama-index-readers-weather-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fyc4fhc1vgzc51ci4h8q0chnjcs94cn2-python3.13-llama-index-readers-weather-0.7.0 \
  /nix/store/ahzmhb09d610mypmwmjy3ddypxqw8fc6-python3.14-llama-index-readers-weather-0.7.0 \
  /nix/store/8bc2a93yywqyw5jms340igdmpg1njb75-python3.13-llama-index-readers-weather-0.7.0-dist \
  /nix/store/6xxb5nck2yrza2n9a8rqp732dsr5fyy4-python3.14-llama-index-readers-weather-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k98cgnnsxgpiarlclr4aafh9my97jjf6-python3.14-llama-index-readers-weather-0.7.0-dist \
  /nix/store/3dwviz0s2k4811b797kqw45r8f3850ic-python3.14-llama-index-readers-weather-0.7.0 \
  /nix/store/nvgidl0jfil43b4wiq186337zcs36ri5-python3.13-llama-index-readers-weather-0.7.0 \
  /nix/store/2wjdhpsbhl65ik1jx6iv70cf7l4bw7m0-python3.13-llama-index-readers-weather-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-weather
