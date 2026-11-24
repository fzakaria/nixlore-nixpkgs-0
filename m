From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.thriftpy2: 0.7.1 -> 0.8.0b1
Date: Tue, 24 Nov 2026 21:51:57 +0000
Message-ID: <592471.c7145491120@nixpkgs.nixlore.dev>
In-Reply-To: <592471@nixpkgs.nixlore.dev>
References: <592471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592471#issuecomment-7145491120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592471`
Commit: [`4f565ec503e43ea75fe2413be27ef96cc7e96ddc`](https://github.com/NixOS/nixpkgs/commit/4f565ec503e43ea75fe2413be27ef96cc7e96ddc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f565ec503e43ea75fe2413be27ef96cc7e96ddc..pull/592471/head))
Merge: [`365027566f61dbe9cd41616b28783b31ba41baab`](https://github.com/NixOS/nixpkgs/commit/365027566f61dbe9cd41616b28783b31ba41baab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45493561268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlljh0z672dj71wid36f9g4z5a3q640r-python3.13-flowlogs-reader-5.0.1 \
  /nix/store/myckp5cxfk1hi7lx9lhrf343w3k4n902-python3.13-parquet-1.3.1-dist \
  /nix/store/10cm813n93051i9hrk4zmrpvhjpiw36r-python3.13-thriftpy2-0.8.0b1-dist \
  /nix/store/klfxw7ii9x8kmz2ip8qjmr7yii7c6ir1-python3.13-parquet-1.3.1 \
  /nix/store/ihp21whym6lsl02qx258vnmwjpyr4bhy-python3.14-flowlogs-reader-5.0.1 \
  /nix/store/7ss7cnh0ay3q4cnp6xfz9469kbs015xb-python3.13-thriftpy2-0.8.0b1 \
  /nix/store/wq46pclz9a3j4hvm3bkr0gd0lr0slcxc-python3.14-flowlogs-reader-5.0.1-dist \
  /nix/store/nb7pvzh2j8isdcd7ljbgx9cw5m2fihyn-python3.13-flowlogs-reader-5.0.1-dist \
  /nix/store/bq1irblzza18k8wm59x4bz3zxjf6l2la-python3.14-parquet-1.3.1-dist \
  /nix/store/79rjb5ixs49rjwksaw4yix3shkqrmawi-python3.14-thriftpy2-0.8.0b1 \
  /nix/store/m636j99a025jvxbg680l8zy31jnb1ksx-python3.14-thriftpy2-0.8.0b1-dist \
  /nix/store/7pi19kkr2p1m07fl0w3kdzqsfhkjz0yv-python3.14-parquet-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0q1y2j08vc7nph5x8rvvpz2zp61a3r2y-python3.14-thriftpy2-0.8.0b1 \
  /nix/store/9iq157p8k5r8505pcpzz5an9wm93d13n-python3.13-thriftpy2-0.8.0b1 \
  /nix/store/hbnpllyc1bcb33qprs7lp55pcfsgqg4b-python3.14-flowlogs-reader-5.0.1-dist \
  /nix/store/2ysdgf29rj6qyw5wp7szr3fl667yda2g-python3.13-flowlogs-reader-5.0.1 \
  /nix/store/hwvzl2cmq5pldq5yzbm719j7ibq02r49-python3.13-flowlogs-reader-5.0.1-dist \
  /nix/store/hx5w3kkir8wd9bny8mj4pbjpc26lmhh3-python3.14-thriftpy2-0.8.0b1-dist \
  /nix/store/k6hf8s800iqbfz571l3ii7gcqy9mpaxi-python3.13-parquet-1.3.1 \
  /nix/store/a2xbxla7ibismvi497mzqm7sn4hjd8gn-python3.14-parquet-1.3.1-dist \
  /nix/store/fn7s208f2jj7avdnvhmvsgyvaqlqpi6b-python3.13-thriftpy2-0.8.0b1-dist \
  /nix/store/5wa07rdgkgxviwjz9mjk4qkpbg2g7y2x-python3.13-parquet-1.3.1-dist \
  /nix/store/dygxikxk7pbj7pdx7sy5igkzw7f7421l-python3.14-flowlogs-reader-5.0.1 \
  /nix/store/ig3ss6zazsqnfdnscrvn8v3k1qm4na3m-python3.14-parquet-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxv26spa3r07mv83p8fss2xldsmnjzp3-python3.14-parquet-1.3.1-dist \
  /nix/store/cn55d9s7gr37qkz48m9byr35981hmsdj-python3.14-parquet-1.3.1 \
  /nix/store/lig3a2v6mbr5ga1122wsh1rj13zzycbn-python3.13-flowlogs-reader-5.0.1 \
  /nix/store/xpl9i285hi0i5xv1fx1xsifsrwa8h696-python3.13-flowlogs-reader-5.0.1-dist \
  /nix/store/pjxhw8wzps3n59s4dkrs06ipg6fkid0c-python3.14-thriftpy2-0.8.0b1-dist \
  /nix/store/i0y2c7yga1f2fcxwvqj3d4p6jyrdwp9i-python3.13-parquet-1.3.1 \
  /nix/store/7dbzk41kcr6dx8fxzmfaq33mcx1ik18h-python3.13-thriftpy2-0.8.0b1-dist \
  /nix/store/bs785khbz65pc9bd4c9hd69z2khbmiim-python3.14-flowlogs-reader-5.0.1-dist \
  /nix/store/v0fd5nqnpq94xpv38sjby6anxdyzyxgn-python3.13-thriftpy2-0.8.0b1 \
  /nix/store/kwbgkv1qa8911yc6m10nax1nlzcg9hhd-python3.13-parquet-1.3.1-dist \
  /nix/store/bd2nd5i8n4j09jy1w6jprnb6rfl7gw1k-python3.14-thriftpy2-0.8.0b1 \
  /nix/store/q6nyx2n2068gba59y9yncc6kdv352x6l-python3.14-flowlogs-reader-5.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.thriftpy2
- python313Packages.parquet
- python314Packages.parquet
- python314Packages.thriftpy2
- python314Packages.flowlogs-reader
- python313Packages.flowlogs-reader

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.thriftpy2
- python313Packages.parquet
- python314Packages.parquet
- python314Packages.thriftpy2
- python314Packages.flowlogs-reader
- python313Packages.flowlogs-reader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.flowlogs-reader
- python313Packages.parquet
- python313Packages.thriftpy2
- python314Packages.flowlogs-reader
- python314Packages.parquet
- python314Packages.thriftpy2
