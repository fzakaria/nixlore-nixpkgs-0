From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: refactor install phase
Date: Sat, 23 May 2026 19:30:27 +0000
Message-ID: <523445.c4526330523@nixpkgs.nixlore.dev>
In-Reply-To: <523445@nixpkgs.nixlore.dev>
References: <523445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523445#issuecomment-4526330523
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523445`
Commit: [`29840958dd7a0e5cfb2846d0b2c7ee53ecb95c68`](https://github.com/NixOS/nixpkgs/commit/29840958dd7a0e5cfb2846d0b2c7ee53ecb95c68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29840958dd7a0e5cfb2846d0b2c7ee53ecb95c68..pull/523445/head))
Merge: [`80b037fb190d0892fb4969d8104be0324187c3f2`](https://github.com/NixOS/nixpkgs/commit/80b037fb190d0892fb4969d8104be0324187c3f2)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26341191592

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523445-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/paj1clrvnim70a16gzmhd1fwjzb7kxci-cabal2nix-2.21.3 \
  /nix/store/fhxccvwwgv2diw0jz0dr7qirxzcpbjj7-fossil-2.28 \
  /nix/store/as8v8ad0ljsiiyk6n3v2dw0ad34a6d1i-luarocks-packages-updater-0.0.1 \
  /nix/store/hzr05vq7aa26pqs0dmn7grk648zcwzm8-luarocks-packages-updater-0.0.1-dist \
  /nix/store/80xv6fqdv08f650plnlhzz9r6xwff98g-nix-prefetch-fossil-26.05 \
  /nix/store/n5mczhpinxv7l7dy7xny8lh88y3p7fia-nix-prefetch-scripts \
  /nix/store/c3ag1clkmsqd6jcyxyzz1i7dk9qg8s4b-nix-update-source-0.7.0 \
  /nix/store/4zzv12d3lafd6j8mi9jy6p3zswgi5x3g-nix-update-source-0.7.0-dist \
  /nix/store/wzyrz0azg32659zyxcnj00r5hban9sbs-ocaml5.4.1-nixtamal-1.5.4 \
  /nix/store/hyyvzx4p6lw5nvmhg2wm7h4085zkv7br-ocaml5.4.1-nixtamal-1.5.4-bin \
  /nix/store/q9dw7vgbmi10wdql35gh2wdcd3djkwmx-ocaml5.4.1-nixtamal-1.5.4-data \
  /nix/store/d7ig5givrwrd8vq228mngbyy5ki6zf4q-ocaml5.4.1-nixtamal-1.5.4-doc \
  /nix/store/7jxvnbcw4armmk6jwvbpzrkn6k5anhd9-ocaml5.4.1-nixtamal-1.5.4-lib \
  /nix/store/f06j1f93la0ms9ivyllgzaxfq2axajmk-ocaml5.4.1-nixtamal-1.5.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523445-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/flggbwn7l1g1xk808903zkgfps09r72a-cabal2nix-2.21.3 \
  /nix/store/byhyb11bcb45alx3i27qgawscn0c1hlb-fossil-2.28 \
  /nix/store/i2jlr6f9wszc8nran6p7svz1gs5wvray-luarocks-packages-updater-0.0.1 \
  /nix/store/pap9lhpbmpq9k7qh95jvlcha5h9r9r96-luarocks-packages-updater-0.0.1-dist \
  /nix/store/9gcb4svy35r7fb7ncchzpfkbf3jycy0j-nix-prefetch-fossil-26.05 \
  /nix/store/kf5x3vn75cygakg8flmxb3892x3k914s-nix-prefetch-scripts \
  /nix/store/6r65nanaral47z1m1k09zxzx0dmpvhdy-nix-update-source-0.7.0 \
  /nix/store/nc6yqf9pcg9cdk7l233aazfd7kjx1y7b-nix-update-source-0.7.0-dist \
  /nix/store/mkqbqchdyl4hr6kcbr9lmvq9r0acjbjl-ocaml5.4.1-nixtamal-1.5.4 \
  /nix/store/n7n20jy0cd7lynvskfncb41hzrhqz7r2-ocaml5.4.1-nixtamal-1.5.4-bin \
  /nix/store/mlm6xavm9lkkqjsrrapvw1qmr79cm8ry-ocaml5.4.1-nixtamal-1.5.4-data \
  /nix/store/fh8kskwgghjygkksdy3py7szxfmqnncp-ocaml5.4.1-nixtamal-1.5.4-doc \
  /nix/store/nk5dr9x0yq9037j2p3q4sw5xzzzzrwcb-ocaml5.4.1-nixtamal-1.5.4-lib \
  /nix/store/9lizj9dmspjbbqcpbysv5xj736104pmj-ocaml5.4.1-nixtamal-1.5.4-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523445-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/cdxywjchv43s8awl70110nr43cbayj7x-cabal2nix-2.21.3 \
  /nix/store/r3jniran65kgacxpxnm02nndh86c9321-fossil-2.28 \
  /nix/store/xzkvb7vv397z3ymw53a5k2jyg6xkh921-luarocks-packages-updater-0.0.1 \
  /nix/store/m3gyl14pfk7y6az6s9q7wgjz6qmpb8dz-luarocks-packages-updater-0.0.1-dist \
  /nix/store/vnrf0z54jrk7zi2l51vmvnh4y4fl8nwh-nix-prefetch-fossil-26.05 \
  /nix/store/5fa2j22bw9g1vlym643cwh5q0hnin41k-nix-prefetch-scripts \
  /nix/store/q8590my4vm6vkql416fp6g9w3cxxcw4i-nix-update-source-0.7.0 \
  /nix/store/pmwainwrn3vsay3rq3gr0f7p8vc5vvnb-nix-update-source-0.7.0-dist \
  /nix/store/k9nzmzgm99wpgdc0srmw57gjbf2i29vf-ocaml5.4.1-nixtamal-1.5.4 \
  /nix/store/473rj7sai46smz9hril6ihdslix7d11l-ocaml5.4.1-nixtamal-1.5.4-bin \
  /nix/store/qdndf14ygi1p4aw62m313nhykaz3q43l-ocaml5.4.1-nixtamal-1.5.4-data \
  /nix/store/44jrj22n44ql66im5pa7hni0qnqg6pgc-ocaml5.4.1-nixtamal-1.5.4-doc \
  /nix/store/mv81p5bgrhv7j3pxkp6q68122lwjgw4h-ocaml5.4.1-nixtamal-1.5.4-lib \
  /nix/store/is6fnv12gbp6j85nvc60i8zlykkkr59y-ocaml5.4.1-nixtamal-1.5.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- cabal2nix
- fossil
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-fossil
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- cabal2nix
- fossil
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-fossil
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- cabal2nix
- fossil
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-fossil
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- nixtamal
- nixtamal.bin
- nixtamal.data
- nixtamal.doc
- nixtamal.lib
- nixtamal.man
