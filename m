From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.28 -> 0.0.29
Date: Sun, 05 Apr 2026 17:26:15 +0000
Message-ID: <506989.c4189231195@nixpkgs.nixlore.dev>
In-Reply-To: <506989@nixpkgs.nixlore.dev>
References: <506989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506989#issuecomment-4189231195
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506989`
Commit: [`e8d150345a4e967b96f0030f77e4bf586bebbc21`](https://github.com/NixOS/nixpkgs/commit/e8d150345a4e967b96f0030f77e4bf586bebbc21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8d150345a4e967b96f0030f77e4bf586bebbc21..pull/506989/head))
Merge: [`278cfe2d8c34d4bc83918daa8dfcf7c3646928e2`](https://github.com/NixOS/nixpkgs/commit/278cfe2d8c34d4bc83918daa8dfcf7c3646928e2)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24006023515

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506989-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8vc8fqj536g08s5757f0lg4ni43cj25d-python3.13-ty-0.0.29 \
  /nix/store/8hzj7y3dp9j3yxyvfss726gz00vvki4x-python3.13-ty-0.0.29-dist \
  /nix/store/jj1qvgx59ay05kw94baqr4fjb656jlrq-python3.14-ty-0.0.29 \
  /nix/store/0a1fi89xcxv3i29idkqn8zrsachjak5x-python3.14-ty-0.0.29-dist \
  /nix/store/mrwsg3d5qaz1qhf621aphqmxm2a257p3-ty-0.0.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506989-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/b7kvxscsxawy694a5c85r59rcrngy9yz-python3.13-ty-0.0.29 \
  /nix/store/zn4bdis40w7gzpmr5a1k8zb2h5906qil-python3.13-ty-0.0.29-dist \
  /nix/store/2lpmm9z4nymmz4g9dc3r5g893x496f74-python3.14-ty-0.0.29 \
  /nix/store/rgcamhd4sjb0vryr5bdi33cyfz4sc5fa-python3.14-ty-0.0.29-dist \
  /nix/store/p53c74nix922v2j0fdlzzwdn5xf1w5kz-ty-0.0.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506989-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/aw45rvr5388f1mkj3p08z94bgrgws8wr-python3.13-ty-0.0.29 \
  /nix/store/n4bdjf8p8m09lkn9znma54nr413py655-python3.13-ty-0.0.29-dist \
  /nix/store/maqkyzkk4b8kccv9vz5yf8021a7zr064-python3.14-ty-0.0.29 \
  /nix/store/na49iq72mi879pw5fq93n1jgl09jwni6-python3.14-ty-0.0.29-dist \
  /nix/store/kfwn3sgv2zd8rhwzidcrym23asx132p3-ty-0.0.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506989-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x45pqc9g8biddqvhwqcr2rhg7dbj9g9h-python3.13-ty-0.0.29 \
  /nix/store/lvyx695c4zn4lkng6np7mbqzp03ii4dq-python3.13-ty-0.0.29-dist \
  /nix/store/i0nnpf6fxjb937s6gzpjib4q6izl3dj1-python3.14-ty-0.0.29 \
  /nix/store/m4gyxsnllrk7hwskbqv8iylv74zhbf95-python3.14-ty-0.0.29-dist \
  /nix/store/2xcmsh30xdxwwb3mlwhdqcdzzb563qcb-ty-0.0.29
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- python313Packages.ty
- python313Packages.ty.dist
- python314Packages.ty
- python314Packages.ty.dist
- ty
