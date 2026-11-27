From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-cli: 0.4.43 -> 0.4.44
Date: Fri, 27 Nov 2026 05:51:04 +0000
Message-ID: <593394.c7211000181@nixpkgs.nixlore.dev>
In-Reply-To: <593394@nixpkgs.nixlore.dev>
References: <593394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593394#issuecomment-7211000181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593394`
Commit: [`a223f21c01c03bfaec11c9f784404f380df00df8`](https://github.com/NixOS/nixpkgs/commit/a223f21c01c03bfaec11c9f784404f380df00df8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a223f21c01c03bfaec11c9f784404f380df00df8..pull/593394/head))
Merge: [`6d4a4bc9ce48184aadb47daf97067b3a9dd56251`](https://github.com/NixOS/nixpkgs/commit/6d4a4bc9ce48184aadb47daf97067b3a9dd56251)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45947561331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4hrdmmq3275pclfncrlb0d4pvwk60sh-python3.14-langgraph-cli-0.4.44-dist \
  /nix/store/wxx0j1vvghsimjkk1mysjr19fg2drakz-python3.13-langgraph-cli-0.4.44 \
  /nix/store/yh4ljazdf5frn2s1fiyw9airyka263sl-python3.14-langgraph-cli-0.4.44 \
  /nix/store/a883dn07mvpg61d8k3vywdv5r0wj0mhj-python3.14-langgraph-cli-0.4.44-dist \
  /nix/store/5idyi7fblnlvp61agf44vdc6syklr6lv-python3.14-langgraph-cli-0.4.44 \
  /nix/store/y4vyqsjcaxkba1m02q0hw977qw6wpmx6-python3.13-langgraph-cli-0.4.44-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mac554xzr12xbyk014w6qfkmdvzcab5-python3.14-langgraph-cli-0.4.44-dist \
  /nix/store/ywybn5xmzkni7cdzrya8x41gbqqs459p-python3.14-langgraph-cli-0.4.44-dist \
  /nix/store/qah8hggk3jwlbx5snlnifjlzgvn5dy53-python3.14-langgraph-cli-0.4.44 \
  /nix/store/b2x9gnfp45y5p1ik5mhk4licrrglqaxj-python3.13-langgraph-cli-0.4.44 \
  /nix/store/yan45j3p5gm12k0s9y64rf8xd1sk3yp0-python3.14-langgraph-cli-0.4.44 \
  /nix/store/qwva3ad654vvwxpv15z3yn9ljqh924v6-python3.13-langgraph-cli-0.4.44-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0a5wq0sszql284c1wk3k1zbw8bql7fdx-python3.14-langgraph-cli-0.4.44 \
  /nix/store/ms0igggc2kv65izrkzmg648n8v1wv58r-python3.13-langgraph-cli-0.4.44 \
  /nix/store/fs27hmmciagxnv24hfx6xsqwidh4rpqh-python3.14-langgraph-cli-0.4.44 \
  /nix/store/q90aqb05xq31yl0grgzny084w3rggfx6-python3.14-langgraph-cli-0.4.44-dist \
  /nix/store/g8kw0r4rmk4ajvkwxvb9r51nk4f7rwyi-python3.13-langgraph-cli-0.4.44-dist \
  /nix/store/3vpygfivd55ca5nbs7qjnq78hy38xm6p-python3.14-langgraph-cli-0.4.44-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.langgraph-cli
- python313Packages.langgraph-cli
- langgraph-cli

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- langgraph-cli
- python314Packages.langgraph-cli
- python313Packages.langgraph-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- langgraph-cli
- python313Packages.langgraph-cli
- python314Packages.langgraph-cli
