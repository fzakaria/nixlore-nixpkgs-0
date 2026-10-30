From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dendropy: 5.1.1 -> 5.1.3
Date: Fri, 30 Oct 2026 07:22:48 +0000
Message-ID: <580122.c6517290145@nixpkgs.nixlore.dev>
In-Reply-To: <580122@nixpkgs.nixlore.dev>
References: <580122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580122#issuecomment-6517290145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580122`
Commit: [`1abb2b13cac2373cbe2c6b478d71cc76226b2117`](https://github.com/NixOS/nixpkgs/commit/1abb2b13cac2373cbe2c6b478d71cc76226b2117) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1abb2b13cac2373cbe2c6b478d71cc76226b2117..pull/580122/head))
Merge: [`f89f98c9cae79245665ea3dd8d6b7e768c437f45`](https://github.com/NixOS/nixpkgs/commit/f89f98c9cae79245665ea3dd8d6b7e768c437f45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019185423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sy045z0dzfw1kcgrfm75zaa1hl9dzk30-python3.13-dendropy-5.1.3-dist \
  /nix/store/qknp2dngcl7ccxp5xkljwwjgfz94ng85-phylophlan-3.2.1-dist \
  /nix/store/j3dfr8cshdv5npmj2m4hcyp5fp1dpd7a-phylophlan-3.2.1 \
  /nix/store/nwgszyir8a7v8yvp82swq1xc98aq6mbi-python3.14-dendropy-5.1.3 \
  /nix/store/vl166zng6dj8jqp1yvgnmrg89zl263qx-python3.14-dendropy-5.1.3-dist \
  /nix/store/ajw04flsd5wa7kx6ndgcjn6rqrkh7sdw-python3.13-dendropy-5.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pl9hs4r0q0jab8g5mzq0293gw555nnh-python3.14-dendropy-5.1.3 \
  /nix/store/q5z5ryr4v3iszbj3pqzkldxr6azs0dlv-python3.14-dendropy-5.1.3-dist \
  /nix/store/97immnhr5hwidgrx73rn1v4zr3m30lnb-python3.13-dendropy-5.1.3-dist \
  /nix/store/f2hii0gz7ngc6plv1mwh5jzlfxcn88ic-python3.13-dendropy-5.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2xdqfb209qypfk4yh8jc7lpz0kgis11-python3.13-dendropy-5.1.3-dist \
  /nix/store/wackby4n2l24hl2spsnhv9qknsfcmwq3-python3.14-dendropy-5.1.3-dist \
  /nix/store/xsp5586kkkckfdhrm3a5f76xp699pzs4-python3.14-dendropy-5.1.3 \
  /nix/store/f91l9cbl7h8pm1r7v6kj2ghxpgsrnr18-python3.13-dendropy-5.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.dendropy
- python314Packages.dendropy
- phylophlan

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.dendropy
- python314Packages.dendropy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.dendropy
- python314Packages.dendropy
