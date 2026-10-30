From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: 11.0.4 -> 11.0.5
Date: Fri, 30 Oct 2026 10:33:11 +0000
Message-ID: <579294.c6520592326@nixpkgs.nixlore.dev>
In-Reply-To: <579294@nixpkgs.nixlore.dev>
References: <579294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579294#issuecomment-6520592326
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579294`
Commit: [`5035710136b58beec8551b3a90989dcd06c1259f`](https://github.com/NixOS/nixpkgs/commit/5035710136b58beec8551b3a90989dcd06c1259f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5035710136b58beec8551b3a90989dcd06c1259f..pull/579294/head))
Merge: [`1e8023298f637f25c3ea1b2c74a843980f1c6e17`](https://github.com/NixOS/nixpkgs/commit/1e8023298f637f25c3ea1b2c74a843980f1c6e17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039995369/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wxlj3dgfq4rpan5bvkdla3gg2y9611z-python3.14-parsedmarc-11.0.5 \
  /nix/store/xqvfwp45fz1362piil3xqriz7v0cnx9a-python3.13-parsedmarc-11.0.5-dashboard \
  /nix/store/gvv3jhr1hajk7vyrc93l6qamg0jnkv1p-python3.13-parsedmarc-11.0.5 \
  /nix/store/15fyi1xg7gjbjfrsiqsviqmrdgiwwnr9-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/n9gzam3vyrf57na6icajhdxz5pnqy584-python3.14-parsedmarc-11.0.5 \
  /nix/store/mcczkyx54x42ansvgavcpz79yqz0m5ms-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/yrfk5xhrqs6lii9aic2x4z3qj0cyw767-python3.13-parsedmarc-11.0.5-dist \
  /nix/store/6vh7bjrcyiiz954sgqcw5zk9vhyjd8m3-python3.14-parsedmarc-11.0.5-dashboard \
  /nix/store/a5wmd9p8kg2kkq0b146hiaazd7zv8sbd-python3.14-parsedmarc-11.0.5-dashboard
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qcq3d643s13mv8ibpfaap742bx3g4i3-python3.13-parsedmarc-11.0.5 \
  /nix/store/jda1nph2l7bsf7ivbq25yyigb8f30a3m-python3.13-parsedmarc-11.0.5-dist \
  /nix/store/iaaxnlxjlgdnf8f9rxak64chplf7f4d9-python3.14-parsedmarc-11.0.5-dashboard \
  /nix/store/c6q3sm210rdqv46qh130mjlw7x6g0kxi-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/3rm7lw93x4kqjmvbgs77xyp4amzxvpkj-python3.14-parsedmarc-11.0.5-dashboard \
  /nix/store/a9hanfwx87bikamvl61zg4yah01z9lmb-python3.14-parsedmarc-11.0.5 \
  /nix/store/laxplqfyc9590j12l0vzawv6wbcsgvcx-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/6a5fdcdymx7vrfykspj9j8yhp6hr66kk-python3.13-parsedmarc-11.0.5-dashboard \
  /nix/store/sj4xscz15m08vkai5cmg8gd95v4fp7sm-python3.14-parsedmarc-11.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yfyqlwx08lvzzliiwbv5j0fhzkwqg6gf-python3.14-parsedmarc-11.0.5 \
  /nix/store/qfjd5czbrjinxyi69fmpp8x5k85lb74w-python3.13-parsedmarc-11.0.5-dashboard \
  /nix/store/fzp6lq1msfkxnx19gyy43r5l855ms506-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/rk5hxd86grvnll9lca1kczy6ak7nv51z-python3.14-parsedmarc-11.0.5 \
  /nix/store/h6h9n2597b4qhkprfbg6jha8pclq7yav-python3.13-parsedmarc-11.0.5-dist \
  /nix/store/28jn8v5i97v3p04qhw72arvy5nagi7qd-python3.14-parsedmarc-11.0.5-dist \
  /nix/store/xp7p6bjfj0krqyly52q78k3ji748m38m-python3.13-parsedmarc-11.0.5 \
  /nix/store/1yf3cz4s6gs3y0kmr61sh7claarbn25z-python3.14-parsedmarc-11.0.5-dashboard \
  /nix/store/mcicch4r0fl1mf0airywhdab42fdzb7v-python3.14-parsedmarc-11.0.5-dashboard
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.parsedmarc
- python314Packages.parsedmarc
- parsedmarc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- parsedmarc
- python314Packages.parsedmarc
- python313Packages.parsedmarc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- parsedmarc
- python313Packages.parsedmarc
- python314Packages.parsedmarc
