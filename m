From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 05:16:33 +0000
Message-ID: <540082.c7183340012@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7183340012
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 540082`
Commit: [`40281550f784f3585cb37b8be40e8b6320f6ef5e`](https://github.com/NixOS/nixpkgs/commit/40281550f784f3585cb37b8be40e8b6320f6ef5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40281550f784f3585cb37b8be40e8b6320f6ef5e..pull/540082/head))
Merge: [`b50c3738cece7c4230aed603af919058c158dd22`](https://github.com/NixOS/nixpkgs/commit/b50c3738cece7c4230aed603af919058c158dd22)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/45745019244/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 7 packages failed to build:

- haskellPackages.xgboost-haskell
- freqtrade
- python313Packages.ccxt
- python314Packages.ccxt
- python314Packages.sb3-contrib
- python313Packages.sb3-contrib
- xgboostWithCuda
:white_check_mark: 18 packages built:

- python313Packages.ast-comments
- python313Packages.pgmpy
- python313Packages.flyingsquid
- python313Packages.datasieve
- python313Packages.pycoingecko
- python313Packages.ta-lib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.ta-lib
- python314Packages.xgboost
- ta-lib
- python314Packages.syne-tune
- xgboost
- python313Packages.syne-tune

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 6 packages failed to build:

- python313Packages.ccxt
- freqtrade
- python314Packages.ccxt
- python314Packages.sb3-contrib
- python313Packages.sb3-contrib
- xgboostWithCuda
:white_check_mark: 18 packages built:

- python313Packages.ast-comments
- python313Packages.flyingsquid
- python313Packages.pycoingecko
- python313Packages.datasieve
- python313Packages.pgmpy
- python313Packages.ta-lib
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.ta-lib
- python314Packages.xgboost
- ta-lib
- python314Packages.syne-tune
- xgboost
- python313Packages.syne-tune

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- haskellPackages.xgboost-haskell
- python313Packages.ccxt
- python313Packages.sb3-contrib
- python314Packages.ccxt
- python314Packages.sb3-contrib
:white_check_mark: 14 packages built:

- python313Packages.ast-comments
- python313Packages.datasieve
- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.pycoingecko
- python313Packages.xgboost
- python314Packages.ast-comments
- python314Packages.datasieve
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.pycoingecko
- python314Packages.syne-tune
- python314Packages.xgboost
- xgboost
