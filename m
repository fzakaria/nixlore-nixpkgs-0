From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.6.2 -> 17.7.0
Date: Sat, 11 Jul 2026 22:43:23 +0000
Message-ID: <540489.c4949029240@nixpkgs.nixlore.dev>
In-Reply-To: <540489@nixpkgs.nixlore.dev>
References: <540489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540489#issuecomment-4949029240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what darwin is doing, lets hope that is either because of the sandbox or fixed in nixpkgs itself.
```
[1](https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29145776261/job/86526978145#step:6:1923)
  topgrade>    Compiling semver v1.0.28
  topgrade> error: linking with `/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  topgrade>   |
  topgrade>   = note:  "/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc" "<1 object files omitted>" "/nix/build/nix-21604-2282457750/source/target/aarch64-apple-darwin/release/deps/rustc2FEWHH/libmac_notification_sys-d3f16b0248db420f.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-*.rlib" "-framework" "CoreFoundation" "-framework" "AppKit" "-framework" "Foundation" "-lSystem" "-framework" "CoreFoundation" "-lobjc" "-framework" "IOKit" "-framework" "IOKit" "-framework" "CoreFoundation" "-lobjc" "-framework" "Foundation" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-L" "/nix/build/nix-21604-2282457750/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-5b7fe1a45fa448c6/out" "-o" "/nix/build/nix-21604-2282457750/source/target/aarch64-apple-darwin/release/deps/topgrade-bea506f3f3073d0e" "-Wl,-dead_strip" "-nodefaultlibs" "/nix/build/nix-21604-2282457750/source/target/aarch64-apple-darwin/release/deps/topgrade_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  topgrade>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
  topgrade>   = note: /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 29613 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
  topgrade>           clang: error: linker command failed with exit code 133 (use -v to see invocation)
  topgrade> 
  topgrade> 
  topgrade> error: could not compile `topgrade` (bin "topgrade") due to 1 previous error
  ```
