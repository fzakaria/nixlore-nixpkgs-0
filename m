From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pamqp: 4.0.1 -> 5.0.0
Date: Tue, 03 Nov 2026 07:18:17 +0000
Message-ID: <582002.c6597778558@nixpkgs.nixlore.dev>
In-Reply-To: <582002@nixpkgs.nixlore.dev>
References: <582002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582002#issuecomment-6597778558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582002`
Commit: [`16ed3aca69c52b29ac03be8c7893d12ede353011`](https://github.com/NixOS/nixpkgs/commit/16ed3aca69c52b29ac03be8c7893d12ede353011) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16ed3aca69c52b29ac03be8c7893d12ede353011..pull/582002/head))
Merge: [`826509596a193d51bcb63c788e48e2242e33cc1a`](https://github.com/NixOS/nixpkgs/commit/826509596a193d51bcb63c788e48e2242e33cc1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41593182881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yps194ll72npzsy90iy29gm9zi9y6i8n-python3.13-aioamqp-0.15.0 \
  /nix/store/dfpyp31i7mg34csnfpnw15wp5pnyswl2-python3.14-aioamqp-0.15.0-dist \
  /nix/store/mz7x1m8hwiicg1k6b64fia72xmjhzq7q-python3.13-pamqp-5.0.0 \
  /nix/store/5z177ba5gnzd33pl7nljslwcprx41i7f-python3.14-aiormq-9.6.4 \
  /nix/store/09z2nf9nzwx36bfgka05xn39sgfgydvd-python3.14-pamqp-5.0.0-dist \
  /nix/store/zgn43pf12gmhc7adv0sy63m0yx80knzy-python3.13-aioamqp-0.15.0-dist \
  /nix/store/wx19p2gj60qx6apznb951cg19m3f9bm1-python3.14-aio-pika-10.1.1-dist \
  /nix/store/zsc77cgnna00s95288nydg2gbqi3gk48-python3.13-aio-pika-10.1.1 \
  /nix/store/s6mni2qbaklakap7hinkyzg5jqb42wxw-python3.14-pamqp-5.0.0 \
  /nix/store/3b2ddkhcji3rc6qf70r9l9dsfjn9kc16-python3.13-aio-pika-10.1.1-dist \
  /nix/store/46x2p7mn2qkcxq6wdrx3cwgiinfnypd1-python3.13-aiormq-9.6.4-dist \
  /nix/store/xliwn5r6z3xc2irq1zg5byr2fpcjj6jr-python3.13-pamqp-5.0.0-dist \
  /nix/store/hl2n60bkvb34glc7qlmrds09ibj9r0jb-python3.14-aio-pika-10.1.1 \
  /nix/store/h1hv0dpnpyahzfyhmk757kvw53f5cvaq-python3.13-aiormq-9.6.4 \
  /nix/store/7i2xy0xzandy9jjxkmzgd3b3iai51206-python3.14-aioamqp-0.15.0 \
  /nix/store/d9qa85ynmm977h61537rgksyfmqvff5w-python3.14-aiormq-9.6.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1hjyfxjzi1kg44a7x0k8a9xf8d0r2hpc-python3.14-aioamqp-0.15.0-dist \
  /nix/store/c7dqqk8w9capajdhzhc7p0lxkzzqcjni-python3.14-pamqp-5.0.0-dist \
  /nix/store/n8pk2bnpxjdgsl7015qk1kinv45alcir-python3.13-aio-pika-10.1.1-dist \
  /nix/store/8qa9yfd74qnh4xxl9rpwg7bq9pp2i6ik-python3.13-aioamqp-0.15.0 \
  /nix/store/vf7zsbdnnbvghvw9nw35kl1dlz7a8mkq-python3.13-aiormq-9.6.4 \
  /nix/store/xbz6pdp6x9y8fm5daqmq59bk3jpvf7v8-python3.13-aiormq-9.6.4-dist \
  /nix/store/jczmga80g63kylgpzr36ayv1jlsvhr7m-python3.14-aioamqp-0.15.0 \
  /nix/store/4bb94x38sys983gb26412l0k1m531dxs-python3.14-aiormq-9.6.4 \
  /nix/store/d60fcp7791wi2x3qnk4zgn84bshr2xd2-python3.14-pamqp-5.0.0 \
  /nix/store/v33by6nfn0yk7f28q7lmsgv87s9q30qk-python3.13-pamqp-5.0.0 \
  /nix/store/9m4icyc2x5k59vy51ak2g5zm8nyc991b-python3.14-aio-pika-10.1.1-dist \
  /nix/store/fdlf4zn62svmwb6x4bbzczlzzf3cpk3l-python3.13-aio-pika-10.1.1 \
  /nix/store/zpf4iwwq447yffx6krpwgqdx902p4qd7-python3.13-aioamqp-0.15.0-dist \
  /nix/store/0p31m93la0fx46vsdwaiydwybq31kd7z-python3.13-pamqp-5.0.0-dist \
  /nix/store/f8x9qlyqpdmlm3lp5b9jzhipjn3l0kfk-python3.14-aiormq-9.6.4-dist \
  /nix/store/y23s5rlrmj1l2phh16bfwpn71rv275wb-python3.14-aio-pika-10.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1zh1rxwn8q5wiqsp80xgxiavpsa061pw-python3.13-aiormq-9.6.4 \
  /nix/store/wgpqrsb3v3him2c9ins0x74nv7y9c2ln-python3.14-aioamqp-0.15.0-dist \
  /nix/store/alrn4bzp0x66al7a8dzm1kx1ppy3ap0z-python3.13-pamqp-5.0.0-dist \
  /nix/store/pfjy78xjwizrf4z6ii9fk9w7ashf176a-python3.13-aio-pika-10.1.1 \
  /nix/store/6sk5bcf4ljlziyhdnrgkrdvnhslv7hd9-python3.14-aiormq-9.6.4 \
  /nix/store/2pkaknhp307sjlmp1sqrsh6privsi04p-python3.14-aio-pika-10.1.1-dist \
  /nix/store/pbf1xh4fzpb2i315mp810b0zcrklfc6a-python3.13-aio-pika-10.1.1-dist \
  /nix/store/kp4qksvibhr39h8qjai5248bdzmzfsyi-python3.14-pamqp-5.0.0 \
  /nix/store/vbg1sd3mnb5andi6a2d2vv0573lvqgpl-python3.14-aio-pika-10.1.1 \
  /nix/store/1a6ai3zvn573j720y4g839fflh5lriab-python3.14-pamqp-5.0.0-dist \
  /nix/store/v4xm5gk0fx2gcmszynsa8xhnl5k2x3yh-python3.14-aiormq-9.6.4-dist \
  /nix/store/kqngggdak4yvr1rkii0fs7wwvyc0yg8p-python3.14-aioamqp-0.15.0 \
  /nix/store/8mz3gw2q3iwcjiikzp6r384h4h6axwbp-python3.13-aiormq-9.6.4-dist \
  /nix/store/q0fijh9x1bi0lgddrp3zlz528x7aw6yb-python3.13-pamqp-5.0.0 \
  /nix/store/mp1zrdpz5a6h6lmkhhbp0r2acfqr29hb-python3.13-aioamqp-0.15.0 \
  /nix/store/bjxjf8kwlvxh9w1kb7fxai9800gdrx7a-python3.13-aioamqp-0.15.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.aioamqp
- python313Packages.pamqp
- python314Packages.aio-pika
- python314Packages.aioamqp
- python314Packages.aiormq
- python314Packages.pamqp
- python313Packages.aiormq
- python313Packages.aio-pika

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.aioamqp
- python313Packages.pamqp
- python313Packages.aiormq
- python313Packages.aio-pika
- python314Packages.aioamqp
- python314Packages.pamqp
- python314Packages.aiormq
- python314Packages.aio-pika

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.aio-pika
- python313Packages.aioamqp
- python313Packages.aiormq
- python313Packages.pamqp
- python314Packages.aio-pika
- python314Packages.aioamqp
- python314Packages.aiormq
- python314Packages.pamqp
