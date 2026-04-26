From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.11] various: gnome-circle 2026-03-14 updates
Date: Sun, 26 Apr 2026 02:27:32 +0000
Message-ID: <504662.c4321085655@nixpkgs.nixlore.dev>
In-Reply-To: <504662@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662#issuecomment-4321085655
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504662`
Commit: [`98c3297c87f3ed6d965c07e7c1d13dcbc1b6f8ab`](https://github.com/NixOS/nixpkgs/commit/98c3297c87f3ed6d965c07e7c1d13dcbc1b6f8ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98c3297c87f3ed6d965c07e7c1d13dcbc1b6f8ab..pull/504662/head))
Merge: [`e8f78cee1cb5b960ee9d34c7b71361f0edd8e2c6`](https://github.com/NixOS/nixpkgs/commit/e8f78cee1cb5b960ee9d34c7b71361f0edd8e2c6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24945730477

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504662-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y081yr8lirkpxnip88lf1sp18i5nldiy-clairvoyant-3.1.12 \
  /nix/store/0bzkcbjbws6y4plxi5p8v7xjj4jnf1ql-commit-4.5 \
  /nix/store/2jl15blyw5yydb8fzj78ahs53l3id6m5-curtail-1.15.0 \
  /nix/store/cby071035w7plrp84mw59371hr48hma5-elastic-1.0.1 \
  /nix/store/vy2r6rq746icg8hiv3acj4r3lqikm9px-exercise-timer-1.9.1 \
  /nix/store/dp035cyian7jbkr306g33cjn2mj5z297-gnome-decoder-0.8.1 \
  /nix/store/9c8npqaq4ffhv1vma2nqxxn4vv6zk633-gnome-graphs-1.8.7 \
  /nix/store/c9whk7a0hb05x3f7hphp9s1f34hxcbnn-gnome-secrets-12.3 \
  /nix/store/grqawfgrjh7swhdsa6i4axan8d61l3lj-iotas-0.12.7 \
  /nix/store/lq8iy918df1wccf5pyw6f82vyc23q8kq-junction-1.12 \
  /nix/store/dm92apmi8xqjm6pg9q30nc31pb8gxxdx-komikku-50.0.1 \
  /nix/store/pq2x97dkwiafrx1fk4g4x73qsvhvm9d9-switcheroo-2.5.2 \
  /nix/store/sz03h8caf6gdazlx8q7ajwxivjqy6b85-tangram-3.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504662-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bzv133f7kk85z3la9adx5fkwi50hrbx8-clairvoyant-3.1.12 \
  /nix/store/xisw2pli5ypfxfm8ljhkhbif8frjnbfk-commit-4.5 \
  /nix/store/jvmp7h1zv8cmkjqyxixvkjbkcnbipq25-curtail-1.15.0 \
  /nix/store/5vbp6ql6sh7v46h0463qxbvv7k7hqbpm-elastic-1.0.1 \
  /nix/store/gv788abxlv9jchnlfk6nbqky5j4kwnrn-exercise-timer-1.9.1 \
  /nix/store/1xlklx35hps8342bhjiki8x296179sgf-gnome-decoder-0.8.1 \
  /nix/store/wbacnnncp3izz75qj1j0b0hr72pdv4dd-gnome-graphs-1.8.7 \
  /nix/store/vgnfk06pkrmrzjh4m0nzwnrq4hs7kwbd-gnome-secrets-12.3 \
  /nix/store/ry57y9kw1mbx9rpqkfs9k21x3i4k5m9h-iotas-0.12.7 \
  /nix/store/g5nbdpyfidd7cqkjm3axm3l3jgwrlrak-junction-1.12 \
  /nix/store/my59yfwghps73v2wf0k7h83ks2s5zbd7-komikku-50.0.1 \
  /nix/store/wf8xmmj7m007lzhikcd9zvnnblx9187c-switcheroo-2.5.2 \
  /nix/store/4lwl3wzdbx1yqbdy7jdzrz3n000y5dzl-tangram-3.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504662-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f062p1kqy4vn1drgr5j3krxwvaswhfjx-curtail-1.15.0 \
  /nix/store/ig6mnm40d00krvnr0pgaxaffi6cj8rrv-elastic-1.0.1 \
  /nix/store/mwp3jxbc4wlwsvpa764rk8h31xzwzcjs-switcheroo-2.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504662-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j7qvp75xa3zbxcpk2qxjy9bw1q62xlnn-curtail-1.15.0 \
  /nix/store/lwwh77h8lpzy4bp91j6qgfw7j6c6sn84-elastic-1.0.1 \
  /nix/store/54kb59ykdaf7asspqc7wdky6933yiyhc-switcheroo-2.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- clairvoyant
- commit
- curtail
- elastic
- exercise-timer
- gnome-decoder
- gnome-graphs
- gnome-secrets
- iotas
- junction
- komikku
- switcheroo
- tangram

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- clairvoyant
- commit
- curtail
- elastic
- exercise-timer
- gnome-decoder
- gnome-graphs
- gnome-secrets
- iotas
- junction
- komikku
- switcheroo
- tangram

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- curtail
- elastic
- switcheroo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- curtail
- elastic
- switcheroo
