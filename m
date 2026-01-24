From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maturin: 1.10.0 -> 1.11.5
Date: Sat, 24 Jan 2026 03:28:02 +0000
Message-ID: <462165.c3793665438@nixpkgs.nixlore.dev>
In-Reply-To: <462165@nixpkgs.nixlore.dev>
References: <462165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462165#issuecomment-3793665438
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462165  -p maturin -p python3Packages.cryptography -p python3Packages.polars --checkout commit`
Commit: [`52894a8084166a08ec7cdba1c5685e80b2f10a3b`](https://github.com/NixOS/nixpkgs/commit/52894a8084166a08ec7cdba1c5685e80b2f10a3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52894a8084166a08ec7cdba1c5685e80b2f10a3b..pull/462165/head))
Merge: [`7a1529d6f31863076442ca56f590d70d96f20f5e`](https://github.com/NixOS/nixpkgs/commit/7a1529d6f31863076442ca56f590d70d96f20f5e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21306268054

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462165-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8gsll1jq8pv273rrjj3k4iwjifagmdq6-maturin-1.11.5 \
  /nix/store/6rnxd4hhm25wl531j5wm2c70wq981mfh-python3.13-cryptography-46.0.3 \
  /nix/store/c87hg3amawcnwi1hkrw21pgdc9crhw00-python3.13-cryptography-46.0.3-dist \
  /nix/store/zp5ln4zx55b90vaq0x4r5q2cvlj1kwjy-python3.13-polars-1.36.1 \
  /nix/store/37fxhhqpn3cz5wmyqb7h0l7rm51ky296-python3.13-polars-1.36.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462165-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gwcn9jximhjfikvsn231sa9y1apkpncr-maturin-1.11.5 \
  /nix/store/zfqg41yq2j7xsj0hh1q6qpr7g4psim8f-python3.13-cryptography-46.0.3 \
  /nix/store/g1qx4rq24nj3yy4fhpq1qld2pm7p5rdf-python3.13-cryptography-46.0.3-dist \
  /nix/store/p5ad26z5ixl6a27w4w0x7p9wi6phwcfn-python3.13-polars-1.36.1 \
  /nix/store/61nd18590mrzdqi4ym0rba2yk86ycpzj-python3.13-polars-1.36.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462165-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wd9fxk1r495whqk42gdf9925vd854k8m-maturin-1.11.5 \
  /nix/store/9qqjy479lplx15f68q60mys38f2wxp53-python3.13-cryptography-46.0.3 \
  /nix/store/908b05hbdz36vpjxawk3vw736g2jidrs-python3.13-cryptography-46.0.3-dist \
  /nix/store/2p1jzqp823qkjzbv7w5gn2yd84hx740x-python3.13-polars-1.36.1 \
  /nix/store/xvcizldg4dfzga753ds1xrzn54n2kf01-python3.13-polars-1.36.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462165-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/arw86xhxa2knwrqv5bdxz28djdv1xliq-maturin-1.11.5 \
  /nix/store/r087zry4fpng15ihh7g4jfd6dncdqlbq-python3.13-cryptography-46.0.3 \
  /nix/store/zx4grkszqn9zcpy6b12g06g9wvz2bcpb-python3.13-cryptography-46.0.3-dist \
  /nix/store/dham39gz44vinyk1mqmvfixgx8jkbnf9-python3.13-polars-1.36.1 \
  /nix/store/dfkbbv9cr19xb57ygr0qwxib93cpzh1m-python3.13-polars-1.36.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- maturin
- python3Packages.cryptography
- python3Packages.cryptography.dist (python3Packages.cryptography.dist.dist)
- python3Packages.polars
- python3Packages.polars.dist (python3Packages.polars.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- maturin
- python3Packages.cryptography
- python3Packages.cryptography.dist (python3Packages.cryptography.dist.dist)
- python3Packages.polars
- python3Packages.polars.dist (python3Packages.polars.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- maturin
- python3Packages.cryptography
- python3Packages.cryptography.dist (python3Packages.cryptography.dist.dist)
- python3Packages.polars
- python3Packages.polars.dist (python3Packages.polars.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- maturin
- python3Packages.cryptography
- python3Packages.cryptography.dist (python3Packages.cryptography.dist.dist)
- python3Packages.polars
- python3Packages.polars.dist (python3Packages.polars.dist.dist)
