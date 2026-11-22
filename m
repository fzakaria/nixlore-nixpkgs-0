From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sbom: 0.3.1 -> 0.5.0
Date: Sun, 22 Nov 2026 20:35:41 +0000
Message-ID: <591741.c7085396352@nixpkgs.nixlore.dev>
In-Reply-To: <591741@nixpkgs.nixlore.dev>
References: <591741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591741#issuecomment-7085396352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591741`
Commit: [`c3195a482fd5d441d01ec821711982b8ce740b37`](https://github.com/NixOS/nixpkgs/commit/c3195a482fd5d441d01ec821711982b8ce740b37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3195a482fd5d441d01ec821711982b8ce740b37..pull/591741/head))
Merge: [`ce434a1b04036e37a507d8bad1eb752dd63de75e`](https://github.com/NixOS/nixpkgs/commit/ce434a1b04036e37a507d8bad1eb752dd63de75e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45064689899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnhqfq6ga068ww2d98h1a3kmbhxxw8j9-python3.14-python-sbom-0.5.0-dist \
  /nix/store/ch7qbb0a5r17sqjd5pq6h91ib6n5icfb-python3.14-turbohtml-1.16.3-dist \
  /nix/store/jcmh0gsks57226ww2c0jrnikj2ry0lm2-python3.13-pipdeptree-4.2.14 \
  /nix/store/jpqmvclappab1xrwn68rhis1sjzv5qzk-python3.13-python-sbom-0.5.0 \
  /nix/store/4cgxgj2100xd63znqm1lffnp4gsa3n78-python3.14-pipdeptree-4.2.14-dist \
  /nix/store/ybnxr5bnyzd055ma001ghz6863a4ipsz-python3.14-python-sbom-0.5.0 \
  /nix/store/xg3m4mmk5cxb17qyqaa6n35q7pmq5bq7-python3.13-pipdeptree-4.2.14-dist \
  /nix/store/4cwxvvm4ibkfgacmg36nxbnghh0i4sys-paperless-ngx-3.5.1 \
  /nix/store/zhq55bba03w9w732bzy38l7nsr2f4s4f-python3.13-python-sbom-0.5.0-dist \
  /nix/store/0kajfw0fjd9f14ki82n0c5h33xqr43nq-paperless-ngx-3.5.1-dist \
  /nix/store/q16gy5nyhi69f1m095g3kyqk5if76pss-python3.13-turbohtml-1.16.3 \
  /nix/store/dsiklx5hrlsp4vgg9icf6yjl83niy9ay-python3.14-pipdeptree-4.2.14 \
  /nix/store/q5ik97s12bfdg0jgazmk6652v591868h-python3.13-turbohtml-1.16.3-dist \
  /nix/store/qv5digrpnswwrjiajw21q90k45jj0q6n-python3.14-turbohtml-1.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i616aixff0sv15bwgphw96kw135503xq-python3.14-pipdeptree-4.2.14 \
  /nix/store/xalx9whv8gifpc44c3ipb1a1l7abfj82-python3.13-turbohtml-1.16.3 \
  /nix/store/s4cr7636jb9hcijxdibdrs5h9h8ph4di-python3.14-turbohtml-1.16.3-dist \
  /nix/store/w4sg39nlahpxx7bqc2fvxcppwks2f8pk-python3.14-turbohtml-1.16.3 \
  /nix/store/8gp97f4h5ad54p6ali64spipnjbz66jj-python3.13-pipdeptree-4.2.14-dist \
  /nix/store/jrw54755dbmh7wd2741qqp092ck61j26-python3.13-pipdeptree-4.2.14 \
  /nix/store/wcd2kpk9k89dlh926rxvmljfplqgaikl-python3.13-python-sbom-0.5.0 \
  /nix/store/j3zzwv06w4p2p10zlx41lsn5a36gvc1a-paperless-ngx-3.5.1-dist \
  /nix/store/wwjy7dzkaknzcgaw4y29zv0l4cgzhj89-python3.14-python-sbom-0.5.0 \
  /nix/store/01vxgpdk0b9i5irw6wa4qkz17gpkjayk-python3.13-python-sbom-0.5.0-dist \
  /nix/store/r4qiqcwd0wb9xalkzidc9ikj5clz5lhs-python3.14-python-sbom-0.5.0-dist \
  /nix/store/ph49834sk10cmxf9xq5l4bkc9jlc0gh0-paperless-ngx-3.5.1 \
  /nix/store/yc85yrma402f97s2yrgsf880pihv9vlf-python3.13-turbohtml-1.16.3-dist \
  /nix/store/q0fzbn6zpfx4w9wd2xvx7l871pqv4hwv-python3.14-pipdeptree-4.2.14-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6a04zdyh84cj564fmlmkphjpc41f549-python3.14-python-sbom-0.5.0-dist \
  /nix/store/p45ycp4zfnmb6qgyis0zi07s43xpf028-paperless-ngx-3.5.1 \
  /nix/store/rdz8gvvi58yvdrhwnps2iiwyl7dlk06b-python3.13-python-sbom-0.5.0-dist \
  /nix/store/snfd9ss0imjliz3a20i3bs68h3p70m7y-python3.14-turbohtml-1.16.3-dist \
  /nix/store/xpc4d8nqykp6zyvpx6krv0zhalsbddc2-python3.13-pipdeptree-4.2.14-dist \
  /nix/store/lnpdblb735s3fz09gp55c24dfivwrddd-python3.13-turbohtml-1.16.3-dist \
  /nix/store/zlnnjz0vdlbq17m08md1k02bikfc1dyz-python3.13-pipdeptree-4.2.14 \
  /nix/store/hm9b9s5ah6h03h2q3qx5g32lg69cmaad-python3.13-python-sbom-0.5.0 \
  /nix/store/zpa4sk55q2m80mn6mqchgjc5kvyv1hcc-python3.14-pipdeptree-4.2.14-dist \
  /nix/store/dg7qdjm317qfxpw2hphswl44xi4l8p2z-python3.13-turbohtml-1.16.3 \
  /nix/store/vp6x0ibzlasf91w5swrqbvikb76b5v6f-paperless-ngx-3.5.1-dist \
  /nix/store/5p6xr9cd92h5cm6bvs8x27pb3gdg84wl-python3.14-pipdeptree-4.2.14 \
  /nix/store/x18kxp20hc4cg670b6sd2j8jpf22jz5p-python3.14-turbohtml-1.16.3 \
  /nix/store/pqvqi0h63z8k5hiybvkh6jdn4wx2kkrn-python3.14-python-sbom-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.python-sbom
- python313Packages.pipdeptree
- python313Packages.turbohtml
- python314Packages.python-sbom
- python314Packages.pipdeptree
- python314Packages.turbohtml
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.python-sbom
- python313Packages.pipdeptree
- python313Packages.turbohtml
- python314Packages.python-sbom
- python314Packages.pipdeptree
- python314Packages.turbohtml
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- paperless-ngx
- python313Packages.pipdeptree
- python313Packages.python-sbom
- python313Packages.turbohtml
- python314Packages.pipdeptree
- python314Packages.python-sbom
- python314Packages.turbohtml
