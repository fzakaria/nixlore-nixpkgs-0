From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioswitcher: 6.5.0 -> 6.7.0
Date: Sun, 29 Nov 2026 09:55:49 +0000
Message-ID: <594956.c7254092324@nixpkgs.nixlore.dev>
In-Reply-To: <594956@nixpkgs.nixlore.dev>
References: <594956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594956#issuecomment-7254092324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594956`
Commit: [`c3d82e093d84ee51519d6d4dcb34b0c3ddaa0dec`](https://github.com/NixOS/nixpkgs/commit/c3d82e093d84ee51519d6d4dcb34b0c3ddaa0dec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3d82e093d84ee51519d6d4dcb34b0c3ddaa0dec..pull/594956/head))
Merge: [`5f8297e9fcf20135b87cd12e63656d57d62a13c7`](https://github.com/NixOS/nixpkgs/commit/5f8297e9fcf20135b87cd12e63656d57d62a13c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249103283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k5cwc7ms3hmp8wmcaqr468w934zkkd2-python3.14-aioswitcher-6.7.0 \
  /nix/store/kadcm1glm4yzx4fgq993wdbwv70whw5p-python3.13-aioswitcher-6.7.0-dist \
  /nix/store/4vzn4ay84p5qh32f3w8cms4p4si62348-python3.13-aioswitcher-6.7.0 \
  /nix/store/b02cy0nqiml3nvx5c5b7nczqn3rq3yj1-homeassistant-test-switcher_kis-2026.11.3 \
  /nix/store/yasg2phjx5d6n18iyvagcl81ssb89zmg-python3.14-aioswitcher-6.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ir6x1y8rm6g0l9yx3hj10qjh5c5w9kkq-homeassistant-test-switcher_kis-2026.11.3 \
  /nix/store/a8l0qr1lm8xgj9ksz5rm51z59y3hzlf3-python3.13-aioswitcher-6.7.0 \
  /nix/store/bq0h12dbb6z9v0jqi29dr7n5jg0wsfb7-python3.14-aioswitcher-6.7.0-dist \
  /nix/store/4wpwprjshg1p4xn83xndchijpls0qm81-python3.13-aioswitcher-6.7.0-dist \
  /nix/store/4zd55klpvzwsz0n4cgag6c9bq6l6vg34-python3.14-aioswitcher-6.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvqcy7lb5v8wcyish21kgy09cs2njq0i-python3.13-aioswitcher-6.7.0-dist \
  /nix/store/9nwd3hbx33nxfz556qf4dysf1hk0d2la-python3.14-aioswitcher-6.7.0 \
  /nix/store/m6n1x0ybcr2wrlg8qmi9pkn3ch79clxf-python3.13-aioswitcher-6.7.0 \
  /nix/store/px8vggg0677rj0gwc2x9c6k9wy7fx92g-python3.14-aioswitcher-6.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.aioswitcher
- python313Packages.aioswitcher
- tests.home-assistant-components.switcher_kis

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.aioswitcher
- python314Packages.aioswitcher
- tests.home-assistant-components.switcher_kis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aioswitcher
- python314Packages.aioswitcher
