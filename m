From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 08:07:29 +0000
Message-ID: <440352.c3257456064@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3257456064
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also got this today:
> 
> ```
> [666/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o
> [667/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o
> [668/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o
> [669/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingInternal.c.o
> [670/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o
> [671/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o
> [672/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingVersionVar.c.o
> [673/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o
> [674/677] Linking C static library lib/builtins/libclang_rt.cc_kext_arm64_osx.a
> FAILED: [code=137] lib/builtins/libclang_rt.cc_kext_arm64_osx.a
> : && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E rm -f lib/builtins/libclang_rt.cc_kext_arm64_osx.a && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/b>
> /bin/sh: line 1: 60824 Killed: 9               /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.cc_kext_arm64_osx.a lib/builtins/CMakeFiles/clang_rt.cc_>
> [675/677] Linking C static library lib/builtins/libclang_rt.builtins_arm64_osx.a
> FAILED: [code=137] lib/builtins/libclang_rt.builtins_arm64_osx.a
> : && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E rm -f lib/builtins/libclang_rt.builtins_arm64_osx.a && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/>
> /bin/sh: line 1: 60808 Killed: 9               /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.builtins_arm64_osx.a lib/builtins/CMakeFiles/clang_rt.bu>
> ninja: build stopped: subcommand failed.
> ```
> 
> Is this also upstream? [@fmbearmf](https://github.com/fmbearmf) if yes, thank you for taking a look and ill wait for upstream and close this afterwards then :)

i'm not sure based off of those logs alone. if you have more that would help
