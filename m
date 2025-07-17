From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.38.3 -> 1.38.5
Date: Thu, 17 Jul 2025 03:50:54 +0000
Message-ID: <425972.c3082364019@nixpkgs.nixlore.dev>
In-Reply-To: <425972@nixpkgs.nixlore.dev>
References: <425972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425972#issuecomment-3082364019
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425972`
Commit: `9e261013657b63c155c6dd7b0791e9c354ad52e9`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- moon

---

Error logs: `aarch64-darwin`

moon
<pre>  CFLAGS_aarch64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Cstrip=symbols)
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2JTS0G3CPRSM1/Cocoa-3JYLT9WOKEQOA.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2JTS0G3CPRSM1/CoreServices-JHHGWWKUQEHR.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2JTS0G3CPRSM1/Foundation-1PDBNHCVG2277.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2JTS0G3CPRSM1/ObjectiveC-3BZNO2G5Z4DBS.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/cdjiamwcmyzbd48jz4nqdmxfpinp9d6w-clang-wrapper-19.1.7/bin/cc" "-Oz" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-moon-1.38.5.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-6c5dddc1af858b28/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>
