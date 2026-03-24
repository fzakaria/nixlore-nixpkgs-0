From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: 8.4.21 -> 8.4.26
Date: Tue, 24 Mar 2026 07:51:25 +0000
Message-ID: <502681.c4116103223@nixpkgs.nixlore.dev>
In-Reply-To: <502681@nixpkgs.nixlore.dev>
References: <502681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502681#issuecomment-4116103223
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin error:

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
       >  4/10 Test  #6: onnxruntime_global_thread_pools_test ....   Passed    0.92 sec
       >       Start  7: onnxruntime_customopregistration_test
       >  5/10 Test  #7: onnxruntime_customopregistration_test ...   Passed    0.04 sec
       >       Start  8: onnxruntime_autoep_test
       >  6/10 Test  #8: onnxruntime_autoep_test .................   Passed    0.27 sec
       >       Start  9: onnxruntime_logging_apis_test
       >  7/10 Test  #9: onnxruntime_logging_apis_test ...........   Passed    0.03 sec
       >       Start 10: onnxruntime_ep_graph_test
       >  8/10 Test #10: onnxruntime_ep_graph_test ...............   Passed    0.22 sec
       >  9/10 Test  #1: onnxruntime_test_all ....................   Passed   28.24 sec
       > 10/10 Test  #2: onnxruntime_provider_test ...............   Passed   63.54 sec
       >
       > 90% tests passed, 1 tests failed out of 10
       >
       > Total Test time (real) =  63.57 sec
       >
       > The following tests FAILED:
       >       5 - onnxruntime_shared_lib_test (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run:
         nix log /nix/store/40iw8x91d2j9v2bd4gygan0hm0kcll5z-onnxruntime-1.24.4.drv

```

I dont have an `aarch64-darwin` machine so i dont know how else i can help other than just disabling this test in `aarch64-darwin`.
