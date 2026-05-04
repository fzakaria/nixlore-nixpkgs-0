From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primer3: fix build
Date: Mon, 04 May 2026 22:41:40 +0000
Message-ID: <516399.c4375035639@nixpkgs.nixlore.dev>
In-Reply-To: <516399@nixpkgs.nixlore.dev>
References: <516399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516399#issuecomment-4375035639
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516399`
Commit: [`0295540e2f3df6ac039d9164537b2959808ea795`](https://github.com/NixOS/nixpkgs/commit/0295540e2f3df6ac039d9164537b2959808ea795) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0295540e2f3df6ac039d9164537b2959808ea795..pull/516399/head))
Merge: [`5ac49100779135044ae9222d3217a52d37d7cc87`](https://github.com/NixOS/nixpkgs/commit/5ac49100779135044ae9222d3217a52d37d7cc87)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25346965916

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516399-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q622v0sbpqablwcwzqh25m8vm7cif8rc-python3.13-dnachisel-3.2.16 \
  /nix/store/xyhb2jdh4a79dlfwgysb44m904z5s2p9-python3.13-dnachisel-3.2.16-dist \
  /nix/store/3mzjy8jjc56xh84a1m5fnf3sv0h1mkk9-python3.13-primer3-2.3.0 \
  /nix/store/v5hyzh41j005w94cld6g9mj1dd628gfb-python3.13-primer3-2.3.0-dist \
  /nix/store/91gnbsv0rca70kyk13cdhjf9sl1y8y7l-python3.14-dnachisel-3.2.16 \
  /nix/store/cg5yxj0wlndp09qnxq0zhg805dp43n9a-python3.14-dnachisel-3.2.16-dist \
  /nix/store/2c1420phizvnja6w8b8inibzllqapi19-python3.14-primer3-2.3.0 \
  /nix/store/mm3mary38mqvi3p0dc2r2ndjifgmr796-python3.14-primer3-2.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516399-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/klfbwi91mcp7x9isfxn1i5aha688a51m-python3.13-dnachisel-3.2.16 \
  /nix/store/w017pga32rndxbg1yqr46dqyb22sd2cz-python3.13-dnachisel-3.2.16-dist \
  /nix/store/zvy08r1bxrjx29mkyflnzy95rbwl9bq7-python3.13-primer3-2.3.0 \
  /nix/store/v455j1nd20cjymh9vav455nx3i0m47b1-python3.13-primer3-2.3.0-dist \
  /nix/store/wgs4idbr6fpwnncp0vgxcclcjjbbgyd0-python3.14-dnachisel-3.2.16 \
  /nix/store/g0fv9rpm1d5y8sn8jnfc8cnqnxxd3lza-python3.14-dnachisel-3.2.16-dist \
  /nix/store/4rxl41m12623n0wh7sivyf0zs6bkkkw1-python3.14-primer3-2.3.0 \
  /nix/store/1zsp3k5my7hh435jw1ljpkal28pq5ijz-python3.14-primer3-2.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516399-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g00rys035bqw86pvlkgr1sabqdi7dlna-python3.13-dnachisel-3.2.16 \
  /nix/store/vxnpknaqs7lwawrnbnwi7bp4chhb0qbk-python3.13-dnachisel-3.2.16-dist \
  /nix/store/w7627z87n34d16qhn06z149vddjsgc26-python3.13-primer3-2.3.0 \
  /nix/store/z6z8wz1325savljcbvqcgy01p6pqgcir-python3.13-primer3-2.3.0-dist \
  /nix/store/3aqm4jm5yxaym3n42d1ymnwjgsjkplsx-python3.14-dnachisel-3.2.16 \
  /nix/store/b73g32bm5ipha4j0p2c8vam8w5905dq9-python3.14-dnachisel-3.2.16-dist \
  /nix/store/0a52vgd1iang9lgjswp9zn4p98ncv41f-python3.14-primer3-2.3.0 \
  /nix/store/djvh3vbph45p64x8im6lc4mmb5rfh7jj-python3.14-primer3-2.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516399-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xwa7psiy1qin0hx8hqgnd5l559qzjf3x-python3.13-dnachisel-3.2.16 \
  /nix/store/k04ygs52cpah2dbv53j8gvg33pyanhfc-python3.13-dnachisel-3.2.16-dist \
  /nix/store/q96awqw6w6x26m6m0jqqqj3030mrbvgw-python3.13-primer3-2.3.0 \
  /nix/store/j4gaim0kyjps9fv8s28v5g5z3cnpry3a-python3.13-primer3-2.3.0-dist \
  /nix/store/529sh26m1628vd1fg1fw5f74pv5ia8kg-python3.14-dnachisel-3.2.16 \
  /nix/store/vvy0cf9mx3xf3qkp3ybjz80nj0956b5s-python3.14-dnachisel-3.2.16-dist \
  /nix/store/qyzwn6ib8cl0acx6bc21wyvp8mgkvh2n-python3.14-primer3-2.3.0 \
  /nix/store/38j0yb4kvcs3pfijkv22pigz98kn2bvr-python3.14-primer3-2.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.primer3
- python313Packages.primer3.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.primer3
- python314Packages.primer3.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.primer3
- python313Packages.primer3.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.primer3
- python314Packages.primer3.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.primer3
- python313Packages.primer3.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.primer3
- python314Packages.primer3.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.primer3
- python313Packages.primer3.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.primer3
- python314Packages.primer3.dist
