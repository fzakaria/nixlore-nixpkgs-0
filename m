From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [testing] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Wed, 24 Sep 2025 06:10:02 +0000
Message-ID: <445695.c3326683779@nixpkgs.nixlore.dev>
In-Reply-To: <445695@nixpkgs.nixlore.dev>
References: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695#issuecomment-3326683779
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445695 -p duckdb -p python312Packages.duckdb -p python313Packages.duckdb`
Commit: [`35c1c7fa4c666f8836f4338752d7b9d5c958cb92`](https://github.com/NixOS/nixpkgs/commit/35c1c7fa4c666f8836f4338752d7b9d5c958cb92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35c1c7fa4c666f8836f4338752d7b9d5c958cb92..pull/445695/head))
Merge: [`9c5db9883595e517217e837b25108d763b19393b`](https://github.com/NixOS/nixpkgs/commit/9c5db9883595e517217e837b25108d763b19393b)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17965656123

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/briwxz7grs55f7h2j3pi7s9ldsvg17qj-duckdb-1.4.0 \
  /nix/store/6k3lrnc2fiknaldi7p4izpchwsy3c52p-duckdb-1.4.0-dev \
  /nix/store/p5rb1knjkk4zxx8bjqidb6vvji2sy33j-duckdb-1.4.0-lib \
  /nix/store/4zd2z96rz8857cnngdiv5yccs347rj9s-python3.12-duckdb-1.4.0 \
  /nix/store/rnyjlx7q7wq01187xri8sf72is56ca8s-python3.12-duckdb-1.4.0-dist \
  /nix/store/vx4qbnk87rip1afz14rfy0wrjwgii8wh-python3.13-duckdb-1.4.0 \
  /nix/store/l9slycf1349zgsvf9s4x28vr0kc9aywg-python3.13-duckdb-1.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445695-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/a7325bxxqr2fi3n5gi1g4mnz363d0fd2-duckdb-1.4.0 \
  /nix/store/id88839vvvbya5bq84r0rnassnhccgnf-duckdb-1.4.0-dev \
  /nix/store/cm95yc1xpvdb1hrm1gd3qj2fbfcs99sz-duckdb-1.4.0-lib \
  /nix/store/flcp9vaqfzd6qysyg0d2a72xg06zs02g-python3.12-duckdb-1.4.0 \
  /nix/store/w4899rss8b5jij1r85h6dqqshmmvpsci-python3.12-duckdb-1.4.0-dist \
  /nix/store/i058bxpx84jg9sklcn38r16b0a0w3gjj-python3.13-duckdb-1.4.0 \
  /nix/store/aaismas63iqsixp4s78z5g6q78mkw5c4-python3.13-duckdb-1.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445695-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/s8hglrngdpc322i35hivazrxk3yraq4i-duckdb-1.4.0 \
  /nix/store/mmi3hv4ilm9zx1a64nn5j0b61b2jrk2c-duckdb-1.4.0-dev \
  /nix/store/swayz8idbzhimd0c491pqnrki4syrya7-duckdb-1.4.0-lib \
  /nix/store/q29s4x90j5rqi9sagv62646jq3c11kai-python3.12-duckdb-1.4.0 \
  /nix/store/lybg2v0isa2jfrpas3a74g0a78azzayw-python3.12-duckdb-1.4.0-dist \
  /nix/store/7vxl7ikiaw3fl3ml7g4099722gjc9xih-python3.13-duckdb-1.4.0 \
  /nix/store/l3w2p6zqlb3a51b69rladbgjl28vzl7x-python3.13-duckdb-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445695-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/fdx3ysshfnajx5dw6145byay6ifyspd0-duckdb-1.4.0 \
  /nix/store/nm3y2ijjn6r771zr3qr1akl8bs6vzacv-duckdb-1.4.0-dev \
  /nix/store/b2gqc5sfsr0k1pi3n7zd4kxdnd78wqff-duckdb-1.4.0-lib \
  /nix/store/3xmhclicgqrmqsl9fbr9nkvfnpwzz6bh-python3.12-duckdb-1.4.0 \
  /nix/store/wmnqiaccx5c34gdsrrlgcwk62h9q2r9m-python3.12-duckdb-1.4.0-dist \
  /nix/store/dyi02a4x38r7k7ckzjjkj9ldp8frlk37-python3.13-duckdb-1.4.0 \
  /nix/store/lfqws0k400n9y284amz2kd7zc126c02z-python3.13-duckdb-1.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
