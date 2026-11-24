From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nextdns: 5.2.0 -> 5.3.0
Date: Tue, 24 Nov 2026 21:50:48 +0000
Message-ID: <592472.c7145465798@nixpkgs.nixlore.dev>
In-Reply-To: <592472@nixpkgs.nixlore.dev>
References: <592472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592472#issuecomment-7145465798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592472`
Commit: [`b43d219995f9be982ad2bc7abfb7804181ca922b`](https://github.com/NixOS/nixpkgs/commit/b43d219995f9be982ad2bc7abfb7804181ca922b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b43d219995f9be982ad2bc7abfb7804181ca922b..pull/592472/head))
Merge: [`f008dd22210426a26040c89015a7ed44cc50f6bf`](https://github.com/NixOS/nixpkgs/commit/f008dd22210426a26040c89015a7ed44cc50f6bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45492749554/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9a22dnwj69h8bc5hlxf67iim5zw86w4z-python3.13-nextdns-5.3.0-dist \
  /nix/store/xfrm5rwrbajy6wa4k7ijbg8ma971gwji-python3.14-nextdns-5.3.0 \
  /nix/store/5jvsml3ip8y20c2c4bfhdma8bc6738hc-python3.13-nextdns-5.3.0 \
  /nix/store/hifb7jzk7nfzslbp9x0bljj0dh5brchw-python3.14-nextdns-5.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1v68ykvwdicfr13l5qk1pi1mcms3zkhx-python3.13-nextdns-5.3.0 \
  /nix/store/qg1nagb67zcpagh56ypj3y7j9n9swj2l-python3.14-nextdns-5.3.0 \
  /nix/store/d999rw2h81bxkf8sh3qhwbbkq6fgx0hv-python3.13-nextdns-5.3.0-dist \
  /nix/store/7k64i0qj84j1bl4hlshvczl7fkgwsjby-python3.14-nextdns-5.3.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.nextdns

  :white_check_mark: 2 packages built:

- python314Packages.nextdns
- python313Packages.nextdns

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.nextdns

  :white_check_mark: 2 packages built:

- python313Packages.nextdns
- python314Packages.nextdns

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.nextdns
- python314Packages.nextdns
