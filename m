From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpnote: 1.25.12 -> 1.25.13
Date: Thu, 24 Jul 2025 07:59:01 +0000
Message-ID: <427982.c3112459028@nixpkgs.nixlore.dev>
In-Reply-To: <427982@nixpkgs.nixlore.dev>
References: <427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427982#issuecomment-3112459028
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427982`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16490992906

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tpnote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tpnote

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tpnote

---

Error logs: `x86_64-darwin`

tpnote
<pre>  CFLAGS_x86_64-apple-darwin = None
  cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/Cocoa-20DYEGRKN97NG.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/CoreServices-1JNICY4GX6X0V.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/Foundation-217YO9PP5G04N.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/26CBTB9PLRNGV/ObjectiveC-2TN2CSVJ05S33.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/lfwjic0icv8fjl6rgpkzihfds6h8bgqp-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "--target=x86_64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/nix/build/nix-build-tpnote-1.25.13.drv-5585-152809030/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-44ac3ea260f68107/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tpnote

---

Error logs: `aarch64-darwin`

tpnote
<pre>  CFLAGS_aarch64-apple-darwin = None
  cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1UZRHNQSPUU/Cocoa-3JYLT9WOKEQOA.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1UZRHNQSPUU/CoreServices-JHHGWWKUQEHR.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1UZRHNQSPUU/Foundation-1PDBNHCVG2277.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1UZRHNQSPUU/ObjectiveC-3BZNO2G5Z4DBS.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/cdjiamwcmyzbd48jz4nqdmxfpinp9d6w-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/nix/build/nix-build-tpnote-1.25.13.drv-5834-2892274136/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-d7d1d7ff4323a3b9/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>
