From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-ly: add yiyu as maintainer, cleanup
Date: Tue, 17 Mar 2026 22:20:52 +0000
Message-ID: <498736.c4078329644@nixpkgs.nixlore.dev>
In-Reply-To: <498736@nixpkgs.nixlore.dev>
References: <498736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498736#issuecomment-4078329644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498736`
Commit: [`90e4e9a25bea89b08bf2a65ff3f98a11be69f5bb`](https://github.com/NixOS/nixpkgs/commit/90e4e9a25bea89b08bf2a65ff3f98a11be69f5bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90e4e9a25bea89b08bf2a65ff3f98a11be69f5bb..pull/498736/head))
Merge: [`952641eae1991b9ffb81d49c7b4efab5a515199d`](https://github.com/NixOS/nixpkgs/commit/952641eae1991b9ffb81d49c7b4efab5a515199d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23218850467

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498736-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bw4qwird6zc8ckg426zqxb134jnmy93v-frescobaldi-4.0.4 \
  /nix/store/348p0bz9af90z828l1s6rx257a1lrxl2-frescobaldi-4.0.4-dist \
  /nix/store/cp0kg10krhifa6bjqmq90inxk292yxfh-python3.13-python-ly-0.9.9 \
  /nix/store/f1mr95ag4g9jyplc2g14nj1b4c9kbjxg-python3.13-python-ly-0.9.9-dist \
  /nix/store/7fk9nwsc7b7xwpfgxbk3pd10bf1r0xf6-python3.14-python-ly-0.9.9 \
  /nix/store/rpkf8c021j1d0lh3fx897j4dnqnxc376-python3.14-python-ly-0.9.9-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498736-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/30ghp1k932jgfhvxca2ww4bqd0xq8fg3-frescobaldi-4.0.4 \
  /nix/store/bd213d9za2n88cw09rwvxfzfiyk7nyim-frescobaldi-4.0.4-dist \
  /nix/store/dglxqzyb84fh4c4vri1glsi7d8cl39b3-python3.13-python-ly-0.9.9 \
  /nix/store/65qx70xfrp5dnz3pg16kdxr8rdfs8n55-python3.13-python-ly-0.9.9-dist \
  /nix/store/02s5q55kdbpy8if5yvv3fa3vlgn0541r-python3.14-python-ly-0.9.9 \
  /nix/store/a0glvhl5wdhk0fpg67z80385s12k8pdv-python3.14-python-ly-0.9.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498736-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hi3j4nq26fgirswq8z7kdvixvnqnz7x-python3.13-python-ly-0.9.9 \
  /nix/store/kfl04b57p2j7l45yygnsws033izig45c-python3.13-python-ly-0.9.9-dist \
  /nix/store/7v0zhwx7427jrwqy2q9gmlfghbavm7cr-python3.14-python-ly-0.9.9 \
  /nix/store/fby5xx0lz5a012y8rcgia9gw80frs0p4-python3.14-python-ly-0.9.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498736-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k37qb7l8adb3lgfx1qkalvzs7vmvjq49-python3.13-python-ly-0.9.9 \
  /nix/store/a7yl9ys22rk4z0976rvp78mjksfcg3qh-python3.13-python-ly-0.9.9-dist \
  /nix/store/b0hapqjm8v9fw82ky6z21j1qy02dgbyb-python3.14-python-ly-0.9.9 \
  /nix/store/g78gw1rjmk6jqvnyry3grgdjp8spyjci-python3.14-python-ly-0.9.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- frescobaldi
- frescobaldi.dist
- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- frescobaldi
- frescobaldi.dist
- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-ly
- python313Packages.python-ly.dist
- python314Packages.python-ly
- python314Packages.python-ly.dist
