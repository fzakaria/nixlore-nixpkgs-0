From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: disable libcxx hardening flags
Date: Wed, 19 Nov 2025 17:13:48 +0000
Message-ID: <463199.c3553821646@nixpkgs.nixlore.dev>
In-Reply-To: <463199@nixpkgs.nixlore.dev>
References: <463199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463199#issuecomment-3553821646
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hello-cpp-aarch64-unknown-linux-gnu> [1/2] Building CXX object CMakeFiles/hello-cpp.dir/main.cpp.o
hello-cpp-aarch64-unknown-linux-gnu> [2/2] Linking CXX executable hello-cpp
hello-cpp-aarch64-unknown-linux-gnu> FAILED: [code=1] hello-cpp
hello-cpp-aarch64-unknown-linux-gnu> : && /nix/store/2j7nd7wmmssr2x95zdvi9qi0w6aq1rd8-aarch64-unknown-linux-gnu-zig-cc-wrapper-0.15.2/bin/aarch64-unknown-linux-gnu-clang++ -O3 -DNDEBUG -Xlinker --dependency-file=CMakeFiles/hello-cpp.dir/link.d CMakeFiles/hello-cpp.dir/main.cpp.o -o hello-cpp   && :
hello-cpp-aarch64-unknown-linux-gnu> error: unsupported linker arg: --dependency-file=CMakeFiles/hello-cpp.dir/link.d
hello-cpp-aarch64-unknown-linux-gnu> ninja: build stopped: subcommand failed.
```
I get this when building with your PR for `pkgsZig.hello-cpp`.
