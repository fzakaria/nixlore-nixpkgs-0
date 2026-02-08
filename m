From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] phpExtensions.luasandbox: 4.1.2 -> 4.1.3
Date: Sun, 08 Feb 2026 15:36:13 +0000
Message-ID: <488252.c3867416610@nixpkgs.nixlore.dev>
In-Reply-To: <488252@nixpkgs.nixlore.dev>
References: <488252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488252#issuecomment-3867416610
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488252`
Commit: [`b90077433f2a9c9ab833024dc8741378cef135a6`](https://github.com/NixOS/nixpkgs/commit/b90077433f2a9c9ab833024dc8741378cef135a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b90077433f2a9c9ab833024dc8741378cef135a6..pull/488252/head))
Merge: [`f579be06e0e54e9449e3202218e8c1e8302f3297`](https://github.com/NixOS/nixpkgs/commit/f579be06e0e54e9449e3202218e8c1e8302f3297)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21800673105

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488252-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7vy3d11xqh89zkcnmgq0c9ncm0hxnbz0-php-luasandbox-4.1.3 \
  /nix/store/93623s3w8h5986r387qq1mhkzp21i81x-php-luasandbox-4.1.3 \
  /nix/store/5kbf91q1q9gl0dhra2il993aviz4pw6b-php-luasandbox-4.1.3 \
  /nix/store/j5p6s0i709fjab870ibbnyb0ln4n93b9-php-luasandbox-4.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488252-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dj1nmcjyds750c3r53ypmzc8nhkphkhs-php-luasandbox-4.1.3 \
  /nix/store/6qadcwcvr01azfcd0g3vgzwd89pv96v6-php-luasandbox-4.1.3 \
  /nix/store/agrmrgyqrskx8rkfwqvkm605sh999zmf-php-luasandbox-4.1.3 \
  /nix/store/0dbjn5v1b3vhx9spiix37j6iwnx443nk-php-luasandbox-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php82Extensions.luasandbox
- php83Extensions.luasandbox
- phpExtensions.luasandbox (php84Extensions.luasandbox)
- php85Extensions.luasandbox

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php82Extensions.luasandbox
- php83Extensions.luasandbox
- phpExtensions.luasandbox (php84Extensions.luasandbox)
- php85Extensions.luasandbox

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
