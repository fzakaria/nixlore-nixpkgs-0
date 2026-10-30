From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vtherm-api: 0.5.0 -> 0.6.2
Date: Fri, 30 Oct 2026 06:17:19 +0000
Message-ID: <579295.c6516354370@nixpkgs.nixlore.dev>
In-Reply-To: <579295@nixpkgs.nixlore.dev>
References: <579295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579295#issuecomment-6516354370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579295`
Commit: [`7c6a63a2db0cd1bdcdabde2c967c15a838b6150b`](https://github.com/NixOS/nixpkgs/commit/7c6a63a2db0cd1bdcdabde2c967c15a838b6150b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c6a63a2db0cd1bdcdabde2c967c15a838b6150b..pull/579295/head))
Merge: [`475d51d906142284067c85049bb78b85f2bbae4d`](https://github.com/NixOS/nixpkgs/commit/475d51d906142284067c85049bb78b85f2bbae4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012955064/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xa0pjpsznl0skpmj68jsxrk0api3xr3f-python3.14-vtherm-api-0.6.2 \
  /nix/store/bcp5dkx0k54xn0dywzligmk56kf2wrf8-python3.14-jmcollin78-versatile_thermostat-10.5.1 \
  /nix/store/1993hfl81vxxqhhijvasg2g1f9w6nngz-python3.14-vtherm-api-0.6.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b190bd6qyw4jqk7fma1cbd7kpck2dbrx-python3.14-vtherm-api-0.6.2-dist \
  /nix/store/jkcfxawr05757asviy7kh438w4q6lcbx-python3.14-vtherm-api-0.6.2 \
  /nix/store/6napa2sclwdlnx4xaz5wjpd62lf9fjdc-python3.14-jmcollin78-versatile_thermostat-10.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.vtherm-api
- home-assistant-custom-components.versatile_thermostat

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.vtherm-api
- home-assistant-custom-components.versatile_thermostat
