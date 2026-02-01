From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: 4.2.0 -> 4.2.1
Date: Sun, 01 Feb 2026 18:27:38 +0000
Message-ID: <484610.c3831712705@nixpkgs.nixlore.dev>
In-Reply-To: <484610@nixpkgs.nixlore.dev>
References: <484610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484610#issuecomment-3831712705
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484610`
Commit: [`750d8495c38eef4dfb98ed07e952c481ffd184b0`](https://github.com/NixOS/nixpkgs/commit/750d8495c38eef4dfb98ed07e952c481ffd184b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/750d8495c38eef4dfb98ed07e952c481ffd184b0..pull/484610/head))
Merge: [`cd66d43fe07f41e13937c8205e8e6ca668e073ac`](https://github.com/NixOS/nixpkgs/commit/cd66d43fe07f41e13937c8205e8e6ca668e073ac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21567806752

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484610-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/67h06wv4pqxp71crawa2lqpjbs2rv2z5-gz-cmake-4.2.1 \
  /nix/store/gmz63fimyy3np2dzy8qdmj7hizcvkrd2-gz-utils-3.1.1 \
  /nix/store/gmyikl5xrx88ly2ha4p7w9sgjjgirnw8-gz-utils-3.1.1-doc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484610-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3zc0936h7bzky45inmz88dh15s64rrx6-gz-cmake-4.2.1 \
  /nix/store/dvpvqiiy4b9j4vb10n35cz3avsv9764x-gz-utils-3.1.1 \
  /nix/store/a4vbf7kadmc0f200i5b8vz0b31k53d95-gz-utils-3.1.1-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484610-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2prlbxm5b9b8jzbxpb4sg0p0zlm5sg3i-gz-cmake-4.2.1 \
  /nix/store/snl93ziys2x35qqhajrk5fv9ar3amhvl-gz-utils-3.1.1 \
  /nix/store/qb44w6wgyvi2cawcy8iy9l31h7mz4phj-gz-utils-3.1.1-doc
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-utils
- gz-utils.doc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-utils
- gz-utils.doc

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- gz-cmake
- gz-utils
- gz-utils.doc

---

Error logs: `x86_64-darwin`

gz-cmake
<pre>-- Found Python3: /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 (found version &quot;3.13.11&quot;) found components: Interpreter
-- The program [cppcheck] was not found! Skipping codecheck setup
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_D.dir/build.make:102: examples/gz_conf_D-prefix/src/gz_conf_D-stamp/gz_conf_D-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1522: examples/CMakeFiles/gz_conf_D.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
-- Found Python3: /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 (found version &quot;3.13.11&quot;) found components: Interpreter
-- The program [cppcheck] was not found! Skipping codecheck setup
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_R.dir/build.make:102: examples/gz_conf_R-prefix/src/gz_conf_R-stamp/gz_conf_R-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1458: examples/CMakeFiles/gz_conf_R.dir/all] Error 2
-- Found Python3: /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 (found version &quot;3.13.11&quot;) found components: Interpreter
-- The program [cppcheck] was not found! Skipping codecheck setup
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_RWD.dir/build.make:102: examples/gz_conf_RWD-prefix/src/gz_conf_RWD-stamp/gz_conf_RWD-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1490: examples/CMakeFiles/gz_conf_RWD.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-utils
- gz-utils.doc
