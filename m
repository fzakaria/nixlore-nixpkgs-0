From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.1.0 -> 1.1.1
Date: Sat, 05 Dec 2026 04:40:50 +0000
Message-ID: <597429.c7432022448@nixpkgs.nixlore.dev>
In-Reply-To: <597429@nixpkgs.nixlore.dev>
References: <597429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597429#issuecomment-7432022448
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how did you guys able to build this? My local machine hit an error for compilation during checkPhase after build

```
cancel@nixos ~> nix build /etc/nixos#nixosConfigurations.nixos.pkgs.llama-cpp
error: Cannot build '/nix/store/2d5p8lmd5jddmym793j9vc7ddxmlhx9n-llama-cpp-1.1.1.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/3k14lz63wpx1zs96yhbv7xnzy6ka8i8p-llama-cpp-1.1.1
         /nix/store/qk6pmqmgkm4xqd7sccmprkcmnqgqv6w9-llama-cpp-1.1.1-dev
       Last 25 log lines:
       > 52/59 Test #67: test-alloc ............................   Passed    0.02 sec
       > 53/59 Test #25: test-chat .............................   Passed   10.91 sec
       > 54/59 Test #53: test-opt ..............................   Passed    9.71 sec
       > 55/59 Test #30: test-fp8-requantize ...................   Passed   16.30 sec
       > 56/59 Test #58: test-tiled-mulmat .....................   Passed   63.37 sec
       > 57/59 Test #36: test-llama-context ....................   Passed  100.56 sec
       > 58/59 Test #39: test-jinja-py .........................   Passed  143.96 sec
       > 59/59 Test #51: test-quantize-target ..................   Passed  159.15 sec
       > 
       > 98% tests passed, 1 tests failed out of 59
       > 
       > Label Time Summary:
       > behavior                  =  44.03 sec*proc (38 tests)
       > behavior backend          =   0.02 sec*proc (1 test)
       > main                      =   2.41 sec*proc (5 tests)
       > main behavior backend     = 357.96 sec*proc (9 tests)
       > model behavior            =   0.20 sec*proc (4 tests)
       > model behavior backend    =   0.04 sec*proc (1 test)
       > python behavior           = 143.96 sec*proc (1 test)
       >
       > Total Test time (real) = 163.57 sec
       >
       > The following tests FAILED:
       >          57 - test-llama-mmap (Failed)                          behavior
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/2d5p8lmd5jddmym793j9vc7ddxmlhx9n-llama-cpp-1.1.1.drv
```
