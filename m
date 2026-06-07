From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-admin: 0.16.0 -> 0.16.1
Date: Sun, 07 Jun 2026 03:38:01 +0000
Message-ID: <528978.c4641320512@nixpkgs.nixlore.dev>
In-Reply-To: <528978@nixpkgs.nixlore.dev>
References: <528978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528978#issuecomment-4641320512
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528978`
Commit: [`fd2e48a710648e9f4c5d4965533e2545dad573a3`](https://github.com/NixOS/nixpkgs/commit/fd2e48a710648e9f4c5d4965533e2545dad573a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd2e48a710648e9f4c5d4965533e2545dad573a3..pull/528978/head))
Merge: [`c0b1f158d8e81d2c7bbb301248df40d042586378`](https://github.com/NixOS/nixpkgs/commit/c0b1f158d8e81d2c7bbb301248df40d042586378)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27081585888

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528978-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a8mv0vn7p3sdzblb2cyl5ha667x4ah3p-python3.13-reflex-0.9.2 \
  /nix/store/ircv5n68fp7019rfbbgz25s1jfjq9nxw-python3.13-reflex-0.9.2-dist \
  /nix/store/2qsy4s9b7x1hdpdffcliajc09yps3mqm-python3.13-starlette-admin-0.16.1 \
  /nix/store/5g2z3b93gc94ivc8cwcqxy7mmfcabbyg-python3.13-starlette-admin-0.16.1-dist \
  /nix/store/1gb85rssz81b1d15labdm8d994d1ql6b-python3.14-reflex-0.9.2 \
  /nix/store/w55cd246wrff1i8yly0cl6dyh14yfvn8-python3.14-reflex-0.9.2-dist \
  /nix/store/9933i898ihryy66sh8kfrkz6i2kj5wzy-python3.14-starlette-admin-0.16.1 \
  /nix/store/qny7vvvlyvbfla22rqsxv628ldrls1d8-python3.14-starlette-admin-0.16.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528978-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iz03ipragbj0skhqvl2fkjybcra71rgw-python3.13-reflex-0.9.2 \
  /nix/store/vyxa38fd8rky3hapryqfhqky0576sif8-python3.13-reflex-0.9.2-dist \
  /nix/store/9q10vvask7vxdxnrplncqd5m22hsbvyk-python3.13-starlette-admin-0.16.1 \
  /nix/store/qywdj7qn1zxx55zasbgw5570wm8k288h-python3.13-starlette-admin-0.16.1-dist \
  /nix/store/yqhq3g6gbl0ww7rkf731f8f2zhqlv2bf-python3.14-reflex-0.9.2 \
  /nix/store/0347x3ahba2drzqyx3ldsfz4h9fncg1c-python3.14-reflex-0.9.2-dist \
  /nix/store/b2wlgpjbzgjsc6ykj6n9vjbh6j50a0qy-python3.14-starlette-admin-0.16.1 \
  /nix/store/gpmmbb49biryvjrpm3ccxk43s0gs3zws-python3.14-starlette-admin-0.16.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528978-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mgb98qsz4102pzf1vllw9569sqq1kfdd-python3.13-starlette-admin-0.16.1 \
  /nix/store/hbig8rs80qrzidxzy93rls6glpiykgmc-python3.13-starlette-admin-0.16.1-dist \
  /nix/store/p24c0pbjznl36dm3wg9f55mvig40897n-python3.14-starlette-admin-0.16.1 \
  /nix/store/rgq2bk1nkz4hf0p7yzxafdk639mczwz4-python3.14-starlette-admin-0.16.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528978-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vczpr391dl4b854vjj310zz144bjx8hq-python3.13-reflex-0.9.2 \
  /nix/store/v7k3yxg8rx169qrp2gf6g9qmfc4rvzi7-python3.13-reflex-0.9.2-dist \
  /nix/store/bp67532am78nc6q5r1a4asmi10l5rph4-python3.13-starlette-admin-0.16.1 \
  /nix/store/dxw46yzz60mi8nav9s7n9m70yhcnmq56-python3.13-starlette-admin-0.16.1-dist \
  /nix/store/qcishk52s137hy4gnhgw65v104a2q9w8-python3.14-reflex-0.9.2 \
  /nix/store/kyilb316j1r165iffyx3j8723yvq0l5d-python3.14-reflex-0.9.2-dist \
  /nix/store/xn2zcqhn0asprgpw8dxf7fvkxwnywfnx-python3.14-starlette-admin-0.16.1 \
  /nix/store/v0py0p78ibsw2yxlxfz7brk2kl1jy455-python3.14-starlette-admin-0.16.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.reflex
- python313Packages.starlette-admin
- python314Packages.reflex
- python314Packages.starlette-admin

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.reflex
- python313Packages.starlette-admin
- python314Packages.reflex
- python314Packages.starlette-admin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.starlette-admin
- python314Packages.starlette-admin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.reflex
- python313Packages.starlette-admin
- python314Packages.reflex
- python314Packages.starlette-admin
