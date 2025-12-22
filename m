From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.luasandbox: 4.1.2 -> 4.1.3
Date: Mon, 22 Dec 2025 19:54:06 +0000
Message-ID: <473141.c3683949699@nixpkgs.nixlore.dev>
In-Reply-To: <473141@nixpkgs.nixlore.dev>
References: <473141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473141#issuecomment-3683949699
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473141`
Commit: [`fde6ec3ce18a05651de1fb1e8880a4204647dfb4`](https://github.com/NixOS/nixpkgs/commit/fde6ec3ce18a05651de1fb1e8880a4204647dfb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fde6ec3ce18a05651de1fb1e8880a4204647dfb4..pull/473141/head))
Merge: [`b49e11b77560ec4bca406359aed1e14b4477f342`](https://github.com/NixOS/nixpkgs/commit/b49e11b77560ec4bca406359aed1e14b4477f342)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20442228341

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473141-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c4389zrys5n96q6fvabns3ps7gbsssra-php-luasandbox-4.1.3 \
  /nix/store/nh8b23f4sq1p5vf5qy46f4rxj3haq81n-php-luasandbox-4.1.3 \
  /nix/store/jwm8qmap92v1ih4bl2yz54b7j530zgw7-php-luasandbox-4.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473141-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kih7djcf3a075m85b091mv77j891lg8s-php-luasandbox-4.1.3 \
  /nix/store/zjkp66masjlg5vdvn049cahy6pnki479-php-luasandbox-4.1.3 \
  /nix/store/fxz1qvv9zq5l213hpgrl2zjg4mpn3s63-php-luasandbox-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php82Extensions.luasandbox
- php83Extensions.luasandbox
- phpExtensions.luasandbox (php84Extensions.luasandbox)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- php82Extensions.luasandbox
- php83Extensions.luasandbox
- phpExtensions.luasandbox (php84Extensions.luasandbox)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
