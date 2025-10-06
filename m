From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prs: 0.5.2 -> 0.5.4
Date: Mon, 06 Oct 2025 13:35:58 +0000
Message-ID: <442179.c3371699279@nixpkgs.nixlore.dev>
In-Reply-To: <442179@nixpkgs.nixlore.dev>
References: <442179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442179#issuecomment-3371699279
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442179`
Commit: [`3729a61f882e0331bf41fde2da15d64a03a982aa`](https://github.com/NixOS/nixpkgs/commit/3729a61f882e0331bf41fde2da15d64a03a982aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3729a61f882e0331bf41fde2da15d64a03a982aa..pull/442179/head))
Merge: [`f443921c8c7bc62dd6bcc1d9ff90cd1197cfd58e`](https://github.com/NixOS/nixpkgs/commit/f443921c8c7bc62dd6bcc1d9ff90cd1197cfd58e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18282244627

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prs

---

Error logs: `x86_64-darwin`

prs
<pre>  CFLAGS_x86_64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/Cocoa-1GU4T6LVU8V8P.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/CoreServices-3TG98OEH4AQQP.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/Foundation-3PRTYFIXGB0J6.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/ObjectiveC-31BR488XSA0EB.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;--target=x86_64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/build/nix-6922-311944345/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-22a92883e430e8ce/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- prs

---

Error logs: `aarch64-darwin`

prs
<pre>  CFLAGS_aarch64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/Cocoa-20QYGI39HNFFC.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/CoreServices-1AT71LDEM22P3.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/Foundation-2XXH82F79KP4C.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/ObjectiveC-38UNNGHFIHXX6.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=11.3&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/build/nix-9698-861361039/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-b8fe7d4a0e7ed52c/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>
