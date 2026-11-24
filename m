From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cma: 4.5.0 -> 4.6.0
Date: Tue, 24 Nov 2026 06:53:14 +0000
Message-ID: <592111.c7124392226@nixpkgs.nixlore.dev>
In-Reply-To: <592111@nixpkgs.nixlore.dev>
References: <592111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592111#issuecomment-7124392226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592111`
Commit: [`ede56cd0ed64843c1cfc39b26ef62c38cc27bc9d`](https://github.com/NixOS/nixpkgs/commit/ede56cd0ed64843c1cfc39b26ef62c38cc27bc9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ede56cd0ed64843c1cfc39b26ef62c38cc27bc9d..pull/592111/head))
Merge: [`02902d0b8d3461d5fb4f5167e0c3b33aa793efc9`](https://github.com/NixOS/nixpkgs/commit/02902d0b8d3461d5fb4f5167e0c3b33aa793efc9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45339896205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zblmq1g814n200ppxabf5xl35mldskd-python3.13-cma-4.6.0-dist \
  /nix/store/h3j8cb1j94kzaw06if7iyp86cij1i4zx-python3.13-pymoo-0.6.1.6-dist \
  /nix/store/2bz8r823kzbykqlmv4nk7kfdacidybmj-python3.13-syne-tune-0.16.0-dist \
  /nix/store/8pnl7dp9078h7x0yig87vklm2gccrk90-python3.14-ax-platform-1.3.1 \
  /nix/store/gkzs7v4n69svhqhn65m1zmhav3yhs5x1-python3.14-pymoo-0.6.1.6-dist \
  /nix/store/p7byg5d0pvbr6afjfdd4q32n1gw9g5gg-python3.14-cma-4.6.0 \
  /nix/store/1sng4fjxwgd1mh63j43lspydf8cycza1-python3.14-syne-tune-0.16.0-dist \
  /nix/store/jnipa4vl1z2i2mkim4lhlk8ckypbfiam-python3.14-pymoo-0.6.1.6 \
  /nix/store/ibn8z3phw7k2f2pfinmii98bcz85yjba-python3.14-cma-4.6.0-dist \
  /nix/store/c42r8q2752qnzs015wps4z09xgng9szx-python3.13-cma-4.6.0 \
  /nix/store/6fdxy54kvnnj836jjy49rh9wgkf3jrgy-python3.14-ax-platform-1.3.1-dist \
  /nix/store/rzmf79syv6mx20lzjwyd9s4969qf4bg5-python3.13-syne-tune-0.16.0 \
  /nix/store/5j2xq0m7r0vk4czzmnpi5s6ghs6419ma-python3.13-pymoo-0.6.1.6 \
  /nix/store/j7c0l1bf54qva0qzw5gbfp1qkmy7f5wm-python3.13-ax-platform-1.3.1 \
  /nix/store/fbz5pv3482z0cxsmg8yafn24f98fxfxg-python3.14-syne-tune-0.16.0 \
  /nix/store/lcql72d6g7mpmxyh99znz5sx5idc71h3-python3.13-ax-platform-1.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cscbgrfg44w3c6pm2xa28mmzy3mqhyf3-python3.13-syne-tune-0.16.0-dist \
  /nix/store/ldyi3j8mdi6jfaq4j8ppcjlmm0w81qwg-python3.14-pymoo-0.6.1.6 \
  /nix/store/x5rnrjwmpk576jpkwjjk0m5q83yqzaki-python3.13-pymoo-0.6.1.6-dist \
  /nix/store/rm09qbmr4f74sp1h505qwj69cgfrj2hs-python3.13-cma-4.6.0 \
  /nix/store/wjx2b9ckmni0mg36gzqb8433p0xw8pn4-python3.14-cma-4.6.0-dist \
  /nix/store/l5ankycjm9q08ikp89jc9wq0vq2g6yjx-python3.13-ax-platform-1.3.1 \
  /nix/store/zzgkna2hc7vqjhpsaaw1xic2rc62ay82-python3.13-syne-tune-0.16.0 \
  /nix/store/j09d9yffgfrjn5jiqx4plkzq1qc5f1h7-python3.14-syne-tune-0.16.0-dist \
  /nix/store/5p9qvv1faa3h0czni8qp8y9hiqifzgl8-python3.14-pymoo-0.6.1.6-dist \
  /nix/store/3ajax521dimkn7glh3pny0p297h19hf0-python3.13-ax-platform-1.3.1-dist \
  /nix/store/7kcwyc2g6yaihwqxylyga2lfcp5j0xy8-python3.14-ax-platform-1.3.1 \
  /nix/store/ihysb8hqfxdljcc89lfc1x23zff2abzx-python3.13-pymoo-0.6.1.6 \
  /nix/store/zjaj7f0gayyj4g6j2jdrzrjyyw5b1c26-python3.13-cma-4.6.0-dist \
  /nix/store/pqr1i826dixwlv2iih5xyskxybcxb9vc-python3.14-cma-4.6.0 \
  /nix/store/2fbymfqs0j5mfrp3b1350ziapr1wwlqa-python3.14-ax-platform-1.3.1-dist \
  /nix/store/rbrk5bj30vf5qr5mih7a5y8946rbm0qc-python3.14-syne-tune-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d10s7n8k1vw39pk4yyqdsl61zsb6463c-python3.14-cma-4.6.0-dist \
  /nix/store/xpaq952gas6d91zbyfv9y0cx7r7ksp04-python3.14-cma-4.6.0 \
  /nix/store/iiiykmlkskm9xa20i41ypbn3ir9cp6in-python3.13-cma-4.6.0 \
  /nix/store/nfi2ib24g1szzrbnv9nlxn920278wdj8-python3.13-cma-4.6.0-dist \
  /nix/store/jfakyr164ins72rqnss8f94zp7ff31pv-python3.13-pymoo-0.6.1.6-dist \
  /nix/store/xp33gxjsh95kcgj93dkmp2g69klb1ni4-python3.13-pymoo-0.6.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.cma
- python313Packages.pymoo
- python314Packages.ax-platform
- python314Packages.cma
- python314Packages.pymoo
- python314Packages.syne-tune
- python313Packages.ax-platform
- python313Packages.syne-tune

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.cma
- python313Packages.pymoo
- python313Packages.ax-platform
- python314Packages.cma
- python313Packages.syne-tune
- python314Packages.ax-platform
- python314Packages.pymoo
- python314Packages.syne-tune

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python314Packages.ax-platform
- python314Packages.pymoo
- python314Packages.syne-tune

  :white_check_mark: 3 packages built:

- python313Packages.cma
- python313Packages.pymoo
- python314Packages.cma
