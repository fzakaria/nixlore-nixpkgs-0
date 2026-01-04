From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oelint-parser: 8.6.2 -> 8.7.0
Date: Sun, 04 Jan 2026 18:52:25 +0000
Message-ID: <476798.c3708331225@nixpkgs.nixlore.dev>
In-Reply-To: <476798@nixpkgs.nixlore.dev>
References: <476798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476798#issuecomment-3708331225
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476798`
Commit: [`27c2ea3e85865e943f1929992ecea96870b62c80`](https://github.com/NixOS/nixpkgs/commit/27c2ea3e85865e943f1929992ecea96870b62c80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27c2ea3e85865e943f1929992ecea96870b62c80..pull/476798/head))
Merge: [`afc4edeabff0a70e8bda5b23cceeb0f13401b95d`](https://github.com/NixOS/nixpkgs/commit/afc4edeabff0a70e8bda5b23cceeb0f13401b95d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20697284805

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476798-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/104wrjrmp94qj7igsaa6vszg34n682jf-bitbake-language-server-0.0.15 \
  /nix/store/w9i4f16w58cwdynjgdlavahdd8d5xwvn-bitbake-language-server-0.0.15-dist \
  /nix/store/rn9vjc36ffv85is8skq90m5qd2qiqrpj-oelint-adv-8.2.2 \
  /nix/store/zyj12841d7glbn6qgsy5vqr84f2wmd21-oelint-adv-8.2.2-dist \
  /nix/store/n9lh4bwakhwv40wrhdjk9md56z6x6jdz-python3.13-oelint-data-1.3.0 \
  /nix/store/kaxch9lj7sbpfdqn49n52nbnyramvm24-python3.13-oelint-data-1.3.0-dist \
  /nix/store/id0yywydji3q0d4rbbzz27bz5as0a615-python3.13-oelint-parser-8.7.0 \
  /nix/store/n2q3lbz5vgvwpgialzgy0wvrlzkpigzz-python3.13-oelint-parser-8.7.0-dist \
  /nix/store/96m8vw4cxakh3zr9ki9wk4px32g6rqhi-python3.14-oelint-data-1.3.0 \
  /nix/store/6bza78a0g8dhqb2b7sfng03lm0a2knd3-python3.14-oelint-data-1.3.0-dist \
  /nix/store/bs73xv6jrsl477apipca0hblfgz9yv32-python3.14-oelint-parser-8.7.0 \
  /nix/store/96z3nalz49m2b43983cd1wwdhjp82rfm-python3.14-oelint-parser-8.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476798-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jvbj0jbhywnzg1v487s3svwbxm3q77bw-bitbake-language-server-0.0.15 \
  /nix/store/ppb60gr63p7jndzm5f5dl9vr54bchc2l-bitbake-language-server-0.0.15-dist \
  /nix/store/cqjv2h6jk5iyhqj4zd48hbz267n1pc5y-oelint-adv-8.2.2 \
  /nix/store/ziza9d1n8g2qrg7dvgpyxyzfbxgmn5rc-oelint-adv-8.2.2-dist \
  /nix/store/q1xssmij9yhchvkj9hh6labrp3ldd44y-python3.13-oelint-data-1.3.0 \
  /nix/store/yxryzyx9ihaz6r9kcim65g3lb062359j-python3.13-oelint-data-1.3.0-dist \
  /nix/store/002v6ix6wj4s5irjllispm4bc777cl3d-python3.13-oelint-parser-8.7.0 \
  /nix/store/flssh195a2w6q9x6b7spz2rg4cxy12mv-python3.13-oelint-parser-8.7.0-dist \
  /nix/store/kli632s2n2qf2ld83ygsv1g04pq2wiik-python3.14-oelint-data-1.3.0 \
  /nix/store/g2b2q4022v1dylapg09j6aqxv4wmpdzr-python3.14-oelint-data-1.3.0-dist \
  /nix/store/w4gmkb7ic611k1ggzybvb1vnqscd0y6k-python3.14-oelint-parser-8.7.0 \
  /nix/store/byhkfwbwzf208kq8qr9hkfslwski70zz-python3.14-oelint-parser-8.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476798-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2jhwvs7fvh7a2bx1hzq9q6jv2phmzvbq-bitbake-language-server-0.0.15 \
  /nix/store/ns08rcgsf9cw9ll01my6yv4py5z5p2q4-bitbake-language-server-0.0.15-dist \
  /nix/store/dvy06isd7fqax44d3fykpv52xy809qk5-oelint-adv-8.2.2 \
  /nix/store/1rk3n9s427ivdnvi6lyc0hvap0g4wjzy-oelint-adv-8.2.2-dist \
  /nix/store/s15i21kbqhnagswf97gv2r4qa92ik5wf-python3.13-oelint-data-1.3.0 \
  /nix/store/y7d3701lxsfw4hnch5dh320jppd5rdna-python3.13-oelint-data-1.3.0-dist \
  /nix/store/yj9l6ij567pykv04sh95q8qqswy3w686-python3.13-oelint-parser-8.7.0 \
  /nix/store/7jjcdrvcpfdhjj5lkccjwrk3i8jfmx18-python3.13-oelint-parser-8.7.0-dist \
  /nix/store/hc69bv6bq7rfn518kyg3axybmddrrzcq-python3.14-oelint-data-1.3.0 \
  /nix/store/i0dqv5vl79j7qgq8bljn5dm5n58kmn15-python3.14-oelint-data-1.3.0-dist \
  /nix/store/rxvdj1c8m4jlm6zmh9fang9rr5gc520h-python3.14-oelint-parser-8.7.0 \
  /nix/store/pkzs517y3i92zp9991pihs6wpcsp081m-python3.14-oelint-parser-8.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476798-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y7p5iwjk76pp1n0ys5vvpg8mab0r8wxi-bitbake-language-server-0.0.15 \
  /nix/store/a87b0dadfk06l5wqc0nlhh83q6smcsy0-bitbake-language-server-0.0.15-dist \
  /nix/store/r9x31ncldyg1wgrba5r14kjsmwkd8082-oelint-adv-8.2.2 \
  /nix/store/jn4cdxnqdhglf0mas3jq0acfarki0pdx-oelint-adv-8.2.2-dist \
  /nix/store/c3skf48hd4sr1zcwy3shiwmybyqgkm6d-python3.13-oelint-data-1.3.0 \
  /nix/store/0ra5qjllq17lsjc6wcygd5jx1l85ibym-python3.13-oelint-data-1.3.0-dist \
  /nix/store/c16k4c91wrs8ars4wi4dc43dy27v3as9-python3.13-oelint-parser-8.7.0 \
  /nix/store/fbb0z1rd86asxm3kvf57zpf429vi012y-python3.13-oelint-parser-8.7.0-dist \
  /nix/store/sblfvwpj1pai3ji6ipba5rlvpwgzjxgf-python3.14-oelint-data-1.3.0 \
  /nix/store/pks9ccflv15l8lppbigwrcm3ip2widmn-python3.14-oelint-data-1.3.0-dist \
  /nix/store/bd8l1qz8k2q7q08lhsgfl3svkakkg4qm-python3.14-oelint-parser-8.7.0 \
  /nix/store/4byrv03ibvmppnmgk82y3yp4gjd3y7xi-python3.14-oelint-parser-8.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.oelint-data
- python313Packages.oelint-data.dist
- python313Packages.oelint-parser
- python313Packages.oelint-parser.dist
- python314Packages.oelint-data
- python314Packages.oelint-data.dist
- python314Packages.oelint-parser
- python314Packages.oelint-parser.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.oelint-data
- python313Packages.oelint-data.dist
- python313Packages.oelint-parser
- python313Packages.oelint-parser.dist
- python314Packages.oelint-data
- python314Packages.oelint-data.dist
- python314Packages.oelint-parser
- python314Packages.oelint-parser.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.oelint-data
- python313Packages.oelint-data.dist
- python313Packages.oelint-parser
- python313Packages.oelint-parser.dist
- python314Packages.oelint-data
- python314Packages.oelint-data.dist
- python314Packages.oelint-parser
- python314Packages.oelint-parser.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- oelint-adv
- oelint-adv.dist
- python313Packages.oelint-data
- python313Packages.oelint-data.dist
- python313Packages.oelint-parser
- python313Packages.oelint-parser.dist
- python314Packages.oelint-data
- python314Packages.oelint-data.dist
- python314Packages.oelint-parser
- python314Packages.oelint-parser.dist
