From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: add passthru test
Date: Sun, 28 Dec 2025 15:52:12 +0000
Message-ID: <474819.c3694843655@nixpkgs.nixlore.dev>
In-Reply-To: <474819@nixpkgs.nixlore.dev>
References: <474819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474819#issuecomment-3694843655
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474819  -p gzip.passthru.tests`
Commit: [`2c8543c3f311750ea569fdf16bdc629718960ce6`](https://github.com/NixOS/nixpkgs/commit/2c8543c3f311750ea569fdf16bdc629718960ce6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c8543c3f311750ea569fdf16bdc629718960ce6..pull/474819/head))
Merge: [`70abc6a8290660345c2ee621ba6a9e05309c8b02`](https://github.com/NixOS/nixpkgs/commit/70abc6a8290660345c2ee621ba6a9e05309c8b02)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20555621468

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m0mcp0lx31f63vn2ma58d9cf8kzc8bsj-gzip-1.14 \
  /nix/store/dmwcafyald8v1vygz1wxs6z6wbq8lg0h-gzip-1.14-info \
  /nix/store/a65sxa89n6m3d5wkjq0ajccpkhbni5fr-gzip-1.14-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474819-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vxi01l1pi975ffl7wi0n03s0sz1ryw8m-gzip-1.14 \
  /nix/store/qqncfnh1h2rmc4f5fxjh7h7xczi6x5s1-gzip-1.14-info \
  /nix/store/qwd2kpi7af1cv76cpy05zjg8vmn3xrcx-gzip-1.14-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474819-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lxl6r7znbksmq3jpbk541gjq49cvbi45-gzip-1.14 \
  /nix/store/f3g3z5j6y1g78k8ymm6vvixv7f2j5vcc-gzip-1.14-info \
  /nix/store/n355q0srplr90fp8b1km074a2b1s1l15-gzip-1.14-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474819-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3xxnbr0vbs8anrrmzhmjl8lc9v5gnx99-gzip-1.14 \
  /nix/store/5bw70cn4i1z5xr80vjn22klr594y6xm7-gzip-1.14-info \
  /nix/store/aij8kq6msnzalqg37vy9qchj5dbjss99-gzip-1.14-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gzip.passthru.tests.makecheck
- gzip.passthru.tests.makecheck.info (gzip.passthru.tests.makecheck.info.info, gzip.passthru.tests.makecheck.info.man)
- gzip.passthru.tests.makecheck.man (gzip.passthru.tests.makecheck.man.info, gzip.passthru.tests.makecheck.man.man)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gzip.passthru.tests.makecheck
- gzip.passthru.tests.makecheck.info (gzip.passthru.tests.makecheck.info.info, gzip.passthru.tests.makecheck.info.man)
- gzip.passthru.tests.makecheck.man (gzip.passthru.tests.makecheck.man.info, gzip.passthru.tests.makecheck.man.man)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gzip.passthru.tests.makecheck
- gzip.passthru.tests.makecheck.info (gzip.passthru.tests.makecheck.info.info, gzip.passthru.tests.makecheck.info.man)
- gzip.passthru.tests.makecheck.man (gzip.passthru.tests.makecheck.man.info, gzip.passthru.tests.makecheck.man.man)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- gzip.passthru.tests.makecheck
- gzip.passthru.tests.makecheck.info (gzip.passthru.tests.makecheck.info.info, gzip.passthru.tests.makecheck.info.man)
- gzip.passthru.tests.makecheck.man (gzip.passthru.tests.makecheck.man.info, gzip.passthru.tests.makecheck.man.man)
