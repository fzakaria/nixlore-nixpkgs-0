From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adafruit-pureio: 1.1.12 -> 1.1.13
Date: Tue, 24 Nov 2026 05:17:05 +0000
Message-ID: <592318.c7122801943@nixpkgs.nixlore.dev>
In-Reply-To: <592318@nixpkgs.nixlore.dev>
References: <592318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592318#issuecomment-7122801943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592318`
Commit: [`3e07703a4bd9eaf86fe4c26e785a0757a8cd86b9`](https://github.com/NixOS/nixpkgs/commit/3e07703a4bd9eaf86fe4c26e785a0757a8cd86b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e07703a4bd9eaf86fe4c26e785a0757a8cd86b9..pull/592318/head))
Merge: [`ba80ff2cace186cefed0235376a79e0d1146b7a1`](https://github.com/NixOS/nixpkgs/commit/ba80ff2cace186cefed0235376a79e0d1146b7a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45331480501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35zm24g1khndqga31gslind426l8g8ab-python3.14-adafruit-pureio-1.1.13 \
  /nix/store/3g080crxzi852b2rjm3kcp97laigvdja-python3.14-adafruit-pureio-1.1.13-dist \
  /nix/store/6v26h0vhhp74xraxaw1gynv5iix8nq0j-python3.13-adafruit-pureio-1.1.13-dist \
  /nix/store/5vzni3y3xixil138rx2wzvbxbhflcy5g-python3.13-adafruit-pureio-1.1.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6207mlh2yc64qw7phwrq2r1yy28v3ri-python3.14-adafruit-pureio-1.1.13-dist \
  /nix/store/y37jakqp9mlf3m5vwn52q56ppjsfc0pk-python3.14-adafruit-pureio-1.1.13 \
  /nix/store/qjh53lb3afi6q73nxzy9iv9jrlghhcd1-python3.13-adafruit-pureio-1.1.13 \
  /nix/store/8xzq4civafx9m11wh37lhfpvwdjf2q1x-python3.13-adafruit-pureio-1.1.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm3f9i8yqwvz4jj9c6sx8890vwcpxyjz-python3.14-adafruit-pureio-1.1.13 \
  /nix/store/mh2kdmyp4gs60a3d237l4nl08cfv21n9-python3.14-adafruit-pureio-1.1.13-dist \
  /nix/store/ki2phjqqinsw008zyhx7pac7gn54f1z1-python3.13-adafruit-pureio-1.1.13-dist \
  /nix/store/pgz0d7dd59qabwdwd15dhh9sh087mjxd-python3.13-adafruit-pureio-1.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.adafruit-pureio
- python314Packages.adafruit-pureio

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.adafruit-pureio
- python314Packages.adafruit-pureio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.adafruit-pureio
- python314Packages.adafruit-pureio
