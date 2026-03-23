From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: 8.4.21 -> 8.4.26
Date: Mon, 23 Mar 2026 20:25:04 +0000
Message-ID: <502681.c4113481555@nixpkgs.nixlore.dev>
In-Reply-To: <502681@nixpkgs.nixlore.dev>
References: <502681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502681#issuecomment-4113481555
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502681](https://github.com/NixOS/nixpkgs/pull/502681)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502681`
Commit: [`9b78bcd95e1ed8e98c105b678528c172eb549864`](https://github.com/NixOS/nixpkgs/commit/9b78bcd95e1ed8e98c105b678528c172eb549864) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b78bcd95e1ed8e98c105b678528c172eb549864..pull/502681/head))
Merge: [`3cb6972d460629b23a079b37c8736a69024ff63a`](https://github.com/NixOS/nixpkgs/commit/3cb6972d460629b23a079b37c8736a69024ff63a)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/23445453291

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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- ultralytics (python313Packages.ultralytics)
- ultralytics.dist (python313Packages.ultralytics.dist)
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

Error not related to update
```
error: Cannot build '/nix/store/40iw8x91d2j9v2bd4gygan0hm0kcll5z-onnxruntime-1.24.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1m7406yk5n4blnc9m2zzs180vkq44inr-onnxruntime-1.24.4-dev
         /nix/store/6cpzmxg3rm5lak24da1xka4i87bqymhi-onnxruntime-1.24.4-dist
         /nix/store/9simji336c4p3nz11v6nc6d24nl632py-onnxruntime-1.24.4
       Last 25 log lines:
       > [  FAILED  ] CApiTest.InMemoryModel_SessionConfigExternalFileFolder_ExternalDataOutsideModelDirectory_FailToLoad
       >
       >  2 FAILED TESTS
       >
       >       Start  6: onnxruntime_global_thread_pools_test
       >  4/10 Test  #6: onnxruntime_global_thread_pools_test ....   Passed    1.17 sec
       >       Start  7: onnxruntime_customopregistration_test
       >  5/10 Test  #7: onnxruntime_customopregistration_test ...   Passed    0.08 sec
       >       Start  8: onnxruntime_autoep_test
       >  6/10 Test  #8: onnxruntime_autoep_test .................   Passed    0.41 sec
       >       Start  9: onnxruntime_logging_apis_test
       >  7/10 Test  #9: onnxruntime_logging_apis_test ...........   Passed    0.03 sec
       >       Start 10: onnxruntime_ep_graph_test
       >  8/10 Test #10: onnxruntime_ep_graph_test ...............   Passed    0.40 sec
       >  9/10 Test  #1: onnxruntime_test_all ....................   Passed   30.63 sec
       > 10/10 Test  #2: onnxruntime_provider_test ...............   Passed   79.02 sec
       >
       > 90% tests passed, 1 tests failed out of 10
       >
       > Total Test time (real) =  79.07 sec
       >
       > The following tests FAILED:
       >       5 - onnxruntime_shared_lib_test (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run:
         nix log /nix/store/40iw8x91d2j9v2bd4gygan0hm0kcll5z-onnxruntime-1.24.4.drv
```
