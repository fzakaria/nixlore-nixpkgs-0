From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: 8.4.21 -> 8.4.26
Date: Tue, 24 Mar 2026 15:22:17 +0000
Message-ID: <502681.c4119151283@nixpkgs.nixlore.dev>
In-Reply-To: <502681@nixpkgs.nixlore.dev>
References: <502681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502681#issuecomment-4119151283
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502681](https://github.com/NixOS/nixpkgs/pull/502681)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502681`
Commit: [`d4faedf72e2ada1c260eee5aade7620486b574f9`](https://github.com/NixOS/nixpkgs/commit/d4faedf72e2ada1c260eee5aade7620486b574f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4faedf72e2ada1c260eee5aade7620486b574f9..pull/502681/head))
Merge: [`f7db02f8dec56a87970c9b96ecb8ae2168cb0f62`](https://github.com/NixOS/nixpkgs/commit/f7db02f8dec56a87970c9b96ecb8ae2168cb0f62)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/23484764615

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

Not related to package ?
```
error: Cannot build '/nix/store/wnhgbvsfapap1mjwwsc20bn2hdmfpn27-onnxruntime-1.24.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1kcggxzwgz2dg3fbq0l8nhq3nml3p1ly-onnxruntime-1.24.4-dist
         /nix/store/1vc5br0vbkls2h4iv0b0rr4i3rr0j0iy-onnxruntime-1.24.4-dev
         /nix/store/ncfsz6jxdzhn6np9d12pz1ypaphz2mn2-onnxruntime-1.24.4
       Last 25 log lines:
       > [ RUN      ] SessionStateTests/SessionStatePrepackingTest.PrePackingTest/3
       > [       OK ] SessionStateTests/SessionStatePrepackingTest.PrePackingTest/3 (0 ms)
       > [----------] 4 tests from SessionStateTests/SessionStatePrepackingTest (3 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 1306 tests from 115 test suites ran. (123189 ms total)
       > [  PASSED  ] 1305 tests.
       > [  FAILED  ] 1 test, listed below:
       > [  FAILED  ] NchwcOptimizerTests.ConvPointwise
       >
       >  1 FAILED TEST
       >   YOU HAVE 2 DISABLED TESTS
       >
       >
       > 10/10 Test  #2: onnxruntime_provider_test ...............   Passed  185.07 sec
       >
       > 80% tests passed, 2 tests failed out of 10
       >
       > Total Test time (real) = 185.12 sec
       >
       > The following tests FAILED:
       >           1 - onnxruntime_test_all (Failed)
       >       5 - onnxruntime_shared_lib_test (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run:
         nix log /nix/store/wnhgbvsfapap1mjwwsc20bn2hdmfpn27-onnxruntime-1.24.4.drv
error: Cannot build '/nix/store/86gsbjdh8afswfxl6mnbcfyfjdpf56dl-python3.14-onnxruntime-1.24.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2j0bpckghy231f5ivsm3sb3n361mdmrs-python3.14-onnxruntime-1.24.4
         /nix/store/nf8l4xj3l858v94cb1mqyjygp3ilba54-python3.14-onnxruntime-1.24.4-dist
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
