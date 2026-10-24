From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 12.2.3 -> 12.3.0
Date: Sat, 24 Oct 2026 04:58:10 +0000
Message-ID: <577623.c6380114059@nixpkgs.nixlore.dev>
In-Reply-To: <577623@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623#issuecomment-6380114059
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 577623`
Commit: [`52032cdb9420d04d62d5ff593fdea0e9850247be`](https://github.com/NixOS/nixpkgs/commit/52032cdb9420d04d62d5ff593fdea0e9850247be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52032cdb9420d04d62d5ff593fdea0e9850247be..pull/577623/head))
Merge: [`e32c51065dbf229a58b5db3296cb01891d1b5ae8`](https://github.com/NixOS/nixpkgs/commit/e32c51065dbf229a58b5db3296cb01891d1b5ae8)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/40060556192/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/dymhwk1n2aa0wk2gj9997dd8hvr7lj4k-mitmproxy2swagger-0.15.0-dist \
  /nix/store/pdyzh3n1ccriaidmcsxlgvsavpgi8hcn-python3.14-http-tools-6.0.1-dist \
  /nix/store/gkzmlpnblmqajwql5mf0p36aciq570py-wapiti-3.3.2 \
  /nix/store/j220m37kd52f0sb0i21vc4w8nycvi494-python3.14-http-tools-6.0.1 \
  /nix/store/2p935y74whr4gzx6q2wn18lbr50730k3-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/dqp5ivkl09rlf9r7ka5wsq5w2hak528x-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/cmjvixgmj8pnpyxw1hfypg0k8ngjyyyl-python3.14-mitmproxy-12.3.0 \
  /nix/store/9vv4vr98ngi6pl0j60mcg0phj3bj12va-python3.13-http-tools-6.0.1-dist \
  /nix/store/a1i1l07dyi8yh97170x2cs4i4gj0z3cb-mitmproxy2swagger-0.15.0 \
  /nix/store/assv36fhwfa5f5i228k8zsxrjgq14mpp-python3.13-http-tools-6.0.1 \
  /nix/store/h2hj33zqz3k0xgv002w0ys0n0dcz694q-python3.13-mitmproxy-12.3.0 \
  /nix/store/q60jggbmscfv3mi6ikbrwm02jiap8mai-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/jwxp437bip47vm6ajrh4g6ypv06lb2j1-wapiti-3.3.2-dist \
  /nix/store/af06jpsjfmnl10hfj040bdxnnc2f1k4w-python3.14-mitmproxy-12.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/v66sx1hk1idz78m7fygnsd98ns0p4gwa-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/xyd12xm8k6qsnji30rvyikcggivpwlhv-python3.13-http-tools-6.0.1-dist \
  /nix/store/47g2b6fikn2i347lxfx8icr2in1n8dhr-python3.13-http-tools-6.0.1 \
  /nix/store/41h8m6hvyvaqjk8sv702vcd13hxnddsv-mitmproxy2swagger-0.15.0 \
  /nix/store/xh6nyn87cls2jq8pqix44i6vv6fr9j1h-python3.14-mitmproxy-12.3.0 \
  /nix/store/7mb83xr73kl5hzgawm3ay471vmpgzgip-python3.14-http-tools-6.0.1-dist \
  /nix/store/k8kx16gmzzsjq50h2zdg00g4jvrfy5xq-python3.13-mitmproxy-12.3.0 \
  /nix/store/9i8d6pwh4z4g3qzhc9r983yiwff0bqpz-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/8c19zfr9pm8p1wnsm46pws3bdz7ymnhf-wapiti-3.3.2-dist \
  /nix/store/zb1v2s4arnykz37aj6ss7z5lxx88sjsh-python3.14-mitmproxy-12.3.0 \
  /nix/store/y57vqm1qqlabq8icj06pmacax7drv8h2-mitmproxy2swagger-0.15.0-dist \
  /nix/store/b5q47ki3cjg7mcg24avwfk6cwh40w04w-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/qqcsyk3di1gq71zr033c680kzq6xni8l-wapiti-3.3.2 \
  /nix/store/dq2jaz0y066v6l3rn5cg1d8fm08lavap-python3.14-http-tools-6.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/i2b5ki63036x4h8vf7pyvyifsij8c1ss-wapiti-3.3.2 \
  /nix/store/9hwhasph4r8q6gy1vn7nrjs1pdyphwr8-python3.13-http-tools-6.0.1 \
  /nix/store/fkz6k16siq7d920zfjqayc4wlpzwfk83-python3.13-http-tools-6.0.1-dist \
  /nix/store/nbvh2mqrc6jbnlzm4i2rgdsfpqy6j7b0-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/8yrf8sh0dd166czcdnlmbhhmfc6s70ml-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/wj8np4v1qzwfrd10vjnqgfjkhym40q3n-wapiti-3.3.2-dist \
  /nix/store/zfhjadm3vvmqlg8q63zslwp8xq2lkcnd-mitmproxy2swagger-0.15.0 \
  /nix/store/g1kpz02zyspaak15816g0a4snf294abs-mitmproxy2swagger-0.15.0-dist \
  /nix/store/bzw1k7x6mycm7czw1ffmpjw3cr6nx2jz-python3.14-mitmproxy-12.3.0 \
  /nix/store/x5ia0p1yvn81di86ngi77gbjyhslhvx8-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/gs6k5zgscj1z31fgqzfn7fva7bn8qg8s-python3.14-http-tools-6.0.1 \
  /nix/store/zy27sg026d5lzi9zmcq9c40508wawxhv-python3.14-http-tools-6.0.1-dist \
  /nix/store/7ayy280x38z8dgfsg4mkr0fxh9cx4xxq-python3.14-mitmproxy-12.3.0 \
  /nix/store/hpqwkbfxk4r584mgs3qljmnwq0r64nla-python3.13-mitmproxy-12.3.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 7 packages built:

- mitmproxy2swagger
- mitmproxy
- python313Packages.mitmproxy
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.http-tools
- wapiti

---
### `aarch64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 7 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.mitmproxy
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.http-tools
- wapiti

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.http-tools
- python313Packages.mitmproxy
- python314Packages.http-tools
- python314Packages.mitmproxy
- wapiti
