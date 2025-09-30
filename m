From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] ncspot: 1.3.0 -> 1.3.1
Date: Tue, 30 Sep 2025 13:47:07 +0000
Message-ID: <446525.c3352264009@nixpkgs.nixlore.dev>
In-Reply-To: <446525@nixpkgs.nixlore.dev>
References: <446525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446525#issuecomment-3352264009
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446525`
Commit: `9b98226a167d55f5cf61b23052c6325c615d668a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncspot

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- ncspot

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ncspot

---

Error logs: `x86_64-darwin`

ncspot
<pre>  CFLAGS_x86_64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Ctarget-feature=-crt-static)
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1E5XZE39L3YKM/Cocoa-37RO1B0HXFWTS.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1E5XZE39L3YKM/CoreServices-2DZGX0CTK59J9.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1E5XZE39L3YKM/Foundation-17S4HMNNTBPUS.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1E5XZE39L3YKM/ObjectiveC-2E9UATLYS90UR.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/p904xvk873s2jazldrrlrb96mrd3i8fd-clang-wrapper-19.1.7/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;--target=x86_64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/private/tmp/nix-build-ncspot-1.3.1.drv-1/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-8ea9846dbdb0b1ab/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

ncspot
<pre>  CFLAGS_aarch64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Ctarget-feature=-crt-static)
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/32F44G2X58KY0/Cocoa-1C3S0F8VB1YQ4.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/32F44G2X58KY0/CoreServices-3OGBPH8XIYO6M.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/32F44G2X58KY0/Foundation-OAXZCVWK1A4V.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/32F44G2X58KY0/ObjectiveC-2PBMT1HNOIMOU.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/bi7wvq4p8s6n13m5m8bwvz3fv7dlpm72-clang-wrapper-19.1.7/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/private/tmp/nix-build-ncspot-1.3.1.drv-0/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-08d67f4966f15a67/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>
