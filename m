From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dwdwfsapi: 1.1.0 -> 1.2.0
Date: Fri, 27 Nov 2026 05:35:14 +0000
Message-ID: <593475.c7210762944@nixpkgs.nixlore.dev>
In-Reply-To: <593475@nixpkgs.nixlore.dev>
References: <593475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593475#issuecomment-7210762944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593475`
Commit: [`e061b9f16c8ee0657e99d55342bfabfefeaff4f2`](https://github.com/NixOS/nixpkgs/commit/e061b9f16c8ee0657e99d55342bfabfefeaff4f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e061b9f16c8ee0657e99d55342bfabfefeaff4f2..pull/593475/head))
Merge: [`0b004634aa71636ba457f8249d0aace99e48c5c0`](https://github.com/NixOS/nixpkgs/commit/0b004634aa71636ba457f8249d0aace99e48c5c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946241317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqcsq26jlqy8irndsv64j0in6x81993l-python3.13-dwdwfsapi-1.2.0 \
  /nix/store/wpf8w2a6rgyl0756v27zvsnp68lh410k-python3.13-dwdwfsapi-1.2.0-dist \
  /nix/store/7kaz27wwnndncgan4ac0accfkwn6jjcr-python3.14-dwdwfsapi-1.2.0-dist \
  /nix/store/32mhlwz5lrzk0ymynf6mrhwwqcd5c606-homeassistant-test-dwd_weather_warnings-2026.11.3 \
  /nix/store/qpw4yp6d9g5wblb2waww4y34r406r2c8-python3.14-dwdwfsapi-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/irs9qjc71kkc6g83nxlffk2msawaicky-python3.14-dwdwfsapi-1.2.0 \
  /nix/store/azw1xgjgn321d86wlj56pd2dadiaaf85-python3.13-dwdwfsapi-1.2.0-dist \
  /nix/store/jgr043qigzjzii2dirch06idf5nvfbn5-homeassistant-test-dwd_weather_warnings-2026.11.3 \
  /nix/store/liwgms0wqhsnr1h0gji4hjiihr2vz3qk-python3.14-dwdwfsapi-1.2.0-dist \
  /nix/store/k9rkdr949x7hjdkvc0lnhxpmi394gp9s-python3.13-dwdwfsapi-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8h70iccc7a0kcpm9q3gg7lkjlyhll0l-python3.13-dwdwfsapi-1.2.0 \
  /nix/store/5zp9nwi0agqsvyk65pkxzdclwm4zph9f-python3.14-dwdwfsapi-1.2.0 \
  /nix/store/1w403bidz291gyphn4a6xsf9vr3d72d9-python3.13-dwdwfsapi-1.2.0-dist \
  /nix/store/gi0a22jr3jcxbagnralybk7vhgj7ddmk-python3.14-dwdwfsapi-1.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.dwdwfsapi
- python314Packages.dwdwfsapi
- tests.home-assistant-components.dwd_weather_warnings

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.dwdwfsapi
- python313Packages.dwdwfsapi
- tests.home-assistant-components.dwd_weather_warnings

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.dwdwfsapi
- python314Packages.dwdwfsapi
