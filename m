From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mysqlclient: 2.3.0 -> 2.3.2
Date: Sun, 29 Nov 2026 06:22:33 +0000
Message-ID: <594857.c7251816065@nixpkgs.nixlore.dev>
In-Reply-To: <594857@nixpkgs.nixlore.dev>
References: <594857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594857#issuecomment-7251816065
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594857`
Commit: [`350023489e2313154d50344e11b7db485b1d8c15`](https://github.com/NixOS/nixpkgs/commit/350023489e2313154d50344e11b7db485b1d8c15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/350023489e2313154d50344e11b7db485b1d8c15..pull/594857/head))
Merge: [`856b8dfb7324322cda4d7d972b61a5373e3bb53e`](https://github.com/NixOS/nixpkgs/commit/856b8dfb7324322cda4d7d972b61a5373e3bb53e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230870256/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv3g377dpnlv5nphz452qbc2ksg133xk-inventree-1.7.2-dist \
  /nix/store/w1yv1lnszny4wzy0d0a6883jswqdmcy2-inventree-1.7.2 \
  /nix/store/ya1xyik0lxspq05g0vl3inap014xn9yl-pytrainer-2.2.1-dist \
  /nix/store/j641c6j1l8ckbm0axhlrqxrcxraj6q2r-powerdns-admin-2026.08.1 \
  /nix/store/7rjvkvmlnkbhgwfrs9jh65br1kk3w49f-python3.13-flask-mysqldb-2.0.0-dist \
  /nix/store/9wyk0hcx88sdp9v1xq1p7jdfkfy5r142-python3.14-flask-mysqldb-2.0.0-dist \
  /nix/store/gb1q8fhw9f85q4xa7xdyrq0hwjf71x8a-python3.14-mlflow-3.18.0 \
  /nix/store/8z5040xadflva71chj4p6nrw6k8pzsmg-python3.13-flask-mysqldb-2.0.0 \
  /nix/store/ay9bcavk15qbkdcyjfk48a9mqrfba6wq-python3.13-mysqlclient-2.3.2-dist \
  /nix/store/63z7b2f56k6rv17x7lgw5xhd8wvg6ca7-pytrainer-2.2.1 \
  /nix/store/m7ms830wikym9gpfh2a26nlnx0c9ldk5-python3.14-mlflow-3.18.0-dist \
  /nix/store/aggklg2l1fg93w35bxmbpxvaygmay241-paperless-ngx-3.5.1-dist \
  /nix/store/pfwnbhnj4jp93r9yg41yv0ayvqc4qz38-python3.13-mysqlclient-2.3.2 \
  /nix/store/mj7b0ggnyzcci0awgcw7cxrj46iidqb4-paperless-ngx-3.5.1 \
  /nix/store/6bk4346vndqq4d6syhgyw9z68cwr2lzw-python3.14-mysqlclient-2.3.2 \
  /nix/store/kb8p6vmdyg6db20ymslpsqdglq62zpzw-python3.14-flask-mysqldb-2.0.0 \
  /nix/store/faajpbn6qky5qspww3zvld8rrdib2zw6-python3.14-mysqlclient-2.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/013zjaf9bhim3g67i54bk8z0yc3nfh0l-powerdns-admin-2026.08.1 \
  /nix/store/9rx1i9ar6zp455lp84g5khx95q20xn0r-python3.14-flask-mysqldb-2.0.0 \
  /nix/store/1g2pk9sm3x6l2bn7xb8cbq3zqb96mk9c-python3.14-flask-mysqldb-2.0.0-dist \
  /nix/store/yphvg4hhvcxxdzl8nyky3crvl477s2y4-python3.14-mysqlclient-2.3.2 \
  /nix/store/sm7n3wn58b7is7lnh6qn1m3z7462xb55-pytrainer-2.2.1-dist \
  /nix/store/ygv6190554z1s7gx0ls4zdf1hy3mfwpp-python3.14-mlflow-3.18.0-dist \
  /nix/store/9dpq70hzsym5ybv672f18d4ygdskf4k7-paperless-ngx-3.5.1-dist \
  /nix/store/8zg93nm8sclj0qhqjsiih1c84d9mdz52-inventree-1.7.2-dist \
  /nix/store/0ba8rl5wc4jb10bfs6qw8z6yfiad4wci-python3.14-mysqlclient-2.3.2-dist \
  /nix/store/a9xb9j57skhh9jaw8v76k8rs0fv22lfz-inventree-1.7.2 \
  /nix/store/na66llqy25adyis19w2y8m6kc69w7qmv-python3.13-flask-mysqldb-2.0.0-dist \
  /nix/store/akxsj0z742jxqvr4d0vnjgix484khsa2-pytrainer-2.2.1 \
  /nix/store/gmzs1fi5kn83jcsc62krcg6iinl7392j-python3.13-flask-mysqldb-2.0.0 \
  /nix/store/chiqxkwc3h2q1v00xkizn1bayyypxd8m-python3.13-mysqlclient-2.3.2 \
  /nix/store/ilihb2yng9vyih529awa83pxixknfyaa-paperless-ngx-3.5.1 \
  /nix/store/4cbfnm8692h5cbizk6ll3bbvb48hvmb5-python3.13-mysqlclient-2.3.2-dist \
  /nix/store/lmhbf821i7w00x7cplkhwrb1ng17ys47-python3.14-mlflow-3.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7i2plvvyc6ah7z0l175znic77lwcr8qh-python3.13-flask-mysqldb-2.0.0-dist \
  /nix/store/ncz1gbywvdaawk17qy2858pvqjv2jg4y-paperless-ngx-3.5.1 \
  /nix/store/y01ir48gpdska8bd26qdaay8rgi8gvp0-python3.14-flask-mysqldb-2.0.0-dist \
  /nix/store/apv2gwy9jddl51abiqmgmyf6n61c3n72-powerdns-admin-2026.08.1 \
  /nix/store/57qvy19m7akv7kbg22khj243lcxriydi-python3.13-flask-mysqldb-2.0.0 \
  /nix/store/483q37w846x5mih83s0mrabj33a5fjv1-python3.14-flask-mysqldb-2.0.0 \
  /nix/store/3nmasgf49gd75jmii8lfw6h2fdxsybs2-python3.13-mysqlclient-2.3.2-dist \
  /nix/store/7dv3c16p020b3dhyxcf6ab6lpr4n0spi-python3.13-mysqlclient-2.3.2 \
  /nix/store/c599vyln3bfdszdk5bgv9c6k7rfsmry1-python3.14-mlflow-3.18.0-dist \
  /nix/store/pypl32ifkvgv7400q0izqf77avibpfgr-paperless-ngx-3.5.1-dist \
  /nix/store/q63888q7nl5hfw5lk60pp7k4bcrqms94-python3.14-mlflow-3.18.0 \
  /nix/store/6ssi5l923k4djp0wmawbikyg9ir71svd-python3.14-mysqlclient-2.3.2-dist \
  /nix/store/6d850lizdl1wa7l7pk17zy4f1fak7ay0-python3.14-mysqlclient-2.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- mlflow-server
- powerdns-admin
- python313Packages.flask-mysqldb
- python313Packages.mysqlclient
- python314Packages.flask-mysqldb
- python314Packages.mysqlclient
- inventree
- paperless-ngx
- pytrainer

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- mlflow-server
- powerdns-admin
- python313Packages.flask-mysqldb
- python313Packages.mysqlclient
- python314Packages.flask-mysqldb
- python314Packages.mysqlclient
- inventree
- pytrainer
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- mlflow-server
- paperless-ngx
- powerdns-admin
- python313Packages.flask-mysqldb
- python313Packages.mysqlclient
- python314Packages.flask-mysqldb
- python314Packages.mysqlclient
