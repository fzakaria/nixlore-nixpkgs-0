From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.4 -> 3.13.1
Date: Mon, 15 Jun 2026 04:34:01 +0000
Message-ID: <518799.c4704589116@nixpkgs.nixlore.dev>
In-Reply-To: <518799@nixpkgs.nixlore.dev>
References: <518799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518799#issuecomment-4704589116
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build `pkgsCross.riscv64.gdal` because apache-orc fails with

```
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash: line 1: /nix/store/wzxh8z23pcvwhg0icg2nw0kcsg0rlwls-protobuf-riscv64-unknown-linux-gnu-34.1/bin/protoc: cannot execute binary file: Exec format error
```

and thrift fails with

```
[ 45%] Generating gen-cpp/Calculator.cpp, gen-cpp/SharedService.cpp, gen-cpp/shared_types.cpp, gen-cpp/tutorial_constants.cpp, gen-cpp/tutorial_types.cpp
/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash: line 1: ../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [tutorial/cpp/CMakeFiles/tutorialgencpp.dir/build.make:74: tutorial/cpp/gen-cpp/Calculator.cpp] Error 126
/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash: line 1: ../../../compiler/cpp/bin/thrift: cannot execute binary file: Exec format error
make[2]: *** [lib/cpp/test/CMakeFiles/testgencpp.dir/build.make:113: lib/cpp/test/gen-cpp/OptionalRequiredTest_types.cpp] Error 126
```
