From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Thu, 26 Feb 2026 20:46:24 +0000
Message-ID: <493604.c3969139523@nixpkgs.nixlore.dev>
In-Reply-To: <493604@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#issuecomment-3969139523
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493604`
Commit: [`f0d576a127e78044495c0758613bc5fdd053ed23`](https://github.com/NixOS/nixpkgs/commit/f0d576a127e78044495c0758613bc5fdd053ed23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0d576a127e78044495c0758613bc5fdd053ed23..pull/493604/head))
Merge: [`07fc8815a05d8495d15cc3b3aa613c9bedb0aade`](https://github.com/NixOS/nixpkgs/commit/07fc8815a05d8495d15cc3b3aa613c9bedb0aade)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/22456647769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493604-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/skkxzx6jsviyj0dwa63g5qqmvb1ffxdd-anki-25.09.2 \
  /nix/store/ssaivdzhvl1950jq250qgk6jg4yniw1i-anki-25.09.2-doc \
  /nix/store/yrwhmng3sld9iy4iw16b6dkxla4bc5dd-anki-25.09.2-lib \
  /nix/store/22i3d3w53kx1h9bd3yv1mhqrs391vbvq-anki-25.09.2-man \
  /nix/store/sh7568kkj0v9vmhcnb53av44ya7fn45f-ki-0-unstable-2023-11-08 \
  /nix/store/j8rxajxpr9kinjf7y1vq6qdiyxrk6g6h-ki-0-unstable-2023-11-08-dist \
  /nix/store/jhagivrc3ixcxa6jqhxsfz4lbv9w9lxr-mnemosyne-2.10.1 \
  /nix/store/xhbcprhfq2nd4i07li3ywn6x70njzkis-mnemosyne-2.10.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493604-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/fm6krxqvcgvzsg6y179avijl5hvjs5vr-anki-25.09.2 \
  /nix/store/59ilbd8z3yc2nqmjsd676fhpzn6313gl-anki-25.09.2-doc \
  /nix/store/7cg39ffm9mjya8vn0g1i4xk8zl5r9bdm-anki-25.09.2-lib \
  /nix/store/0n9bhfis36w8jh7lyxxzwkn2v7b81kzh-anki-25.09.2-man \
  /nix/store/4rq5z29zqg9hwxhfayakgp5cl25fn8my-ki-0-unstable-2023-11-08 \
  /nix/store/sa9lc4cjbcrslmgw08k2sdlfbxbqgz50-ki-0-unstable-2023-11-08-dist \
  /nix/store/vfqdqpvzq45f7yw5bjspl68r4gq5pii9-mnemosyne-2.10.1 \
  /nix/store/w0b5c7fwyx8vsm63sanipx73s6m9a7zs-mnemosyne-2.10.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493604-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/npwa1cq22j5s4wn6j6m26pblnj22nldh-anki-25.09.2 \
  /nix/store/c6azlrvi8c4r9j7jad5ljrlgd72fhpkz-anki-25.09.2-doc \
  /nix/store/7lsv1rv4nlmm7xzfkpk1c4c0ngczaxxp-anki-25.09.2-lib \
  /nix/store/cwd9iw841m3sqh7a5rjyic0grapr5zlk-anki-25.09.2-man \
  /nix/store/w94n5nxh9z8jsay44y98p24zrpm0jdmx-ki-0-unstable-2023-11-08 \
  /nix/store/ll12y2mr9nxgpifdz7wgghn4q18pzgyw-ki-0-unstable-2023-11-08-dist \
  /nix/store/izp7hxv124al0lphsx7jnj5cw5bvlbj0-mnemosyne-2.10.1 \
  /nix/store/17crxva7qmynllvxlj17jpcbvbcj2n1m-mnemosyne-2.10.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493604-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/vhnc6d54ajzp6144jkjg5dv53xzkn7fv-anki-25.09.2 \
  /nix/store/hnrla34qxwp098f3zx45aclfglzqwy2l-anki-25.09.2-doc \
  /nix/store/mly926k40bb51br02mam3rl24galzaad-anki-25.09.2-lib \
  /nix/store/0xx7mpilri7p7xs3dk7gzz8qwq19hirk-anki-25.09.2-man \
  /nix/store/xsic5ayc4k89rdrf8vkz4jrsf5kmzl77-ki-0-unstable-2023-11-08 \
  /nix/store/lkxngndqsdxjyq21ihhdgmai6pqmn25i-ki-0-unstable-2023-11-08-dist \
  /nix/store/53lrsynhjqnip4yrs20zv4hzy1kki6jp-mnemosyne-2.10.1 \
  /nix/store/h9zgn0imcwxka2jwsq2h44c581fjc3f6-mnemosyne-2.10.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 8 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 8 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
