From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.51.0 -> 0.51.1
Date: Sat, 07 Nov 2026 07:10:50 +0000
Message-ID: <584303.c6703760825@nixpkgs.nixlore.dev>
In-Reply-To: <584303@nixpkgs.nixlore.dev>
References: <584303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584303#issuecomment-6703760825
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584303`
Commit: [`67211fdc286d844074bf5e7a2f8472187dd648a0`](https://github.com/NixOS/nixpkgs/commit/67211fdc286d844074bf5e7a2f8472187dd648a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67211fdc286d844074bf5e7a2f8472187dd648a0..pull/584303/head))
Merge: [`6473806e7535853aec1148f9ab00d0f6822f5d45`](https://github.com/NixOS/nixpkgs/commit/6473806e7535853aec1148f9ab00d0f6822f5d45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348197547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjb0b0g4vy2jwpz23sir0nd5i7cwxm3j-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/cjqhrvn80czclvjgrjmvm4409bx43fbv-python3.13-ast-grep-py-0.51.1-dist \
  /nix/store/c9n6f794rzkq62zpa2r41azs2hh3l0q0-ast-grep-0.51.1 \
  /nix/store/rv2zhhnwncqmgz1rqzqvzckqk9h5q6cb-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/2ly1pmgwgb1wdykws5pzx02ri147458m-python3.14-ast-grep-py-0.51.1 \
  /nix/store/ibv20qnjfgwzqz67r6122pzs1v5a0dxp-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/baazgvd9sm8rlnfsczjx57caql7j4gh3-python3.13-ast-grep-cli-0.51.1-dist \
  /nix/store/68ds7x8gsmnd0ga4flhibwl2mzdhj8c4-python3.13-ast-grep-cli-0.51.1 \
  /nix/store/r5b0jv6zv1q1r986nvgjkgxk5xdhkz0x-python3.14-ast-grep-py-0.51.1-dist \
  /nix/store/pv715acgqhg681567h6vvr0sxj5933i0-serpl-0.3.11 \
  /nix/store/vrc6f4ww8gc56zwyii9vk3krmgp5rkzk-python3.14-ast-grep-cli-0.51.1-dist \
  /nix/store/85yf4a1lh56d1yqi62mkff2ma2anysmq-python3.14-ast-grep-cli-0.51.1 \
  /nix/store/7mycxfj0g4rj1lawjwg1hhf60h5q0zq6-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/im0zy01427ll3xgn51iphq2hg7x08nfs-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/gwnxrcs9ax506mpz3dhgfdg800111wjp-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/9mx6wz9wsv4lgh994yvfsh7bs60l8732-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/l9dd6nb7fg06fb0v8bhvrcrh86z5gd9i-python3.13-ast-grep-py-0.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9smx84r4gvsqr713isa50259b4cbk8l-python3.13-ast-grep-cli-0.51.1-dist \
  /nix/store/rzds6z4dipvafczv98f998r7rr1cb6a7-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/0qr0r1hdc2mhnfw3va4ny0x0sxbijld2-python3.14-ast-grep-cli-0.51.1 \
  /nix/store/4zycfyjmi39rl5q2q2hfzsw3gd4fh7w5-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/iligyqfmwyqmpnn8rdd7qlsbacfidmh8-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/a9lz8yphmz66xbaifx122531z47si0cp-python3.13-ast-grep-py-0.51.1-dist \
  /nix/store/qrfysjiik2rajlrcscw2z6rrfp147zdd-python3.14-ast-grep-cli-0.51.1-dist \
  /nix/store/5wrikrcanrkpzmhdfcj8zcz25a3vlahn-serpl-0.3.11 \
  /nix/store/l4j0bx58qa8gkdx39h36v6rd01j5vvl0-python3.13-ast-grep-cli-0.51.1 \
  /nix/store/4dic55145ypd0cygpmk61nq2fpw7ihyz-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/dvql28gdpp004v761m8r5gki2n5iyakq-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/w67g1sxchaj179qapqwvgx801s2l5zhx-python3.14-ast-grep-py-0.51.1 \
  /nix/store/hkynkjr7fha4nyxx3ib9li0bxrpxb030-python3.13-ast-grep-py-0.51.1 \
  /nix/store/4zfdz084sc781hy71ghbd88iyn271hk4-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/9yw1gkawr64is8g5vsdla21n8byr479d-python3.14-ast-grep-py-0.51.1-dist \
  /nix/store/6mxyjjx54ydr9fwfjlr3c74ym9r93lk8-ast-grep-0.51.1 \
  /nix/store/ywlyz5wgngh2kxc90yscnrmckhpk35a9-luajit2.1-grug-far.nvim-1.6.78-1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwsjcgsigqlca859pa9sgl1dscb5a6pa-ast-grep-0.51.1 \
  /nix/store/mday8yydxr6k5dl3x2dcvyrmgllcdac0-python3.13-ast-grep-py-0.51.1-dist \
  /nix/store/zivcgkg060a2i0961q5sxvbs7q9bsicf-python3.14-ast-grep-cli-0.51.1 \
  /nix/store/57wzgifdk64p0n6l4m9x08xsy7fp8gl2-lua5.5-grug-far.nvim-1.6.78-1 \
  /nix/store/12yhkzgqvld48n7yhii0d3h55pfvrzrw-lua5.2-grug-far.nvim-1.6.78-1 \
  /nix/store/9niaihzqgr7k0qcdaa73872j6anjbw54-python3.14-ast-grep-py-0.51.1-dist \
  /nix/store/lcz63jg3c6bhcrs1kgh2822pnprx2r5a-lua5.4-grug-far.nvim-1.6.78-1 \
  /nix/store/hh69kjkyvgc3m1y9by04wbk49425bzja-lua5.3-grug-far.nvim-1.6.78-1 \
  /nix/store/6cxxr4mham1ps9vm14mp2wblpjc379cl-python3.13-ast-grep-cli-0.51.1 \
  /nix/store/7hypgg5fyqp3j1wam49k0wgjbg3plaq3-python3.14-ast-grep-cli-0.51.1-dist \
  /nix/store/knidg84c8bb8qy5zvr1xmgsr112ghcsm-lua5.1-grug-far.nvim-1.6.78-1 \
  /nix/store/d8qhnc6a5dn995f6d2gwy8qgvm0l0dmk-python3.13-ast-grep-py-0.51.1 \
  /nix/store/14ihna8gsm7f4gia60q20gxzkwlmaa3n-vimplugin-luajit2.1-grug-far.nvim-1.6.78-1 \
  /nix/store/6wdkch4dc9z0f8m3k6yac9q96ygxbmi0-python3.14-ast-grep-py-0.51.1 \
  /nix/store/by5giyq49w6g73jb02mm3jlxibaq6z36-python3.13-ast-grep-cli-0.51.1-dist \
  /nix/store/a7dya6kgss7kn48xzlriblz9nq90nzxv-serpl-0.3.11 \
  /nix/store/xx7il70pmdhwrzyj3640qqrlq77ll047-luajit2.1-grug-far.nvim-1.6.78-1
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- ast-grep
- lua51Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- lua52Packages.grug-far-nvim
- lua53Packages.grug-far-nvim
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- ast-grep
- lua52Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- lua53Packages.grug-far-nvim
- lua51Packages.grug-far-nvim
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- ast-grep
- lua51Packages.grug-far-nvim
- lua52Packages.grug-far-nvim
- lua53Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- lua55Packages.grug-far-nvim
- luajitPackages.grug-far-nvim
- python313Packages.ast-grep-cli
- python313Packages.ast-grep-py
- python314Packages.ast-grep-cli
- python314Packages.ast-grep-py
- serpl
- vimPlugins.grug-far-nvim
