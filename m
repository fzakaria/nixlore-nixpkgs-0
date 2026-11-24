From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.7.0 -> 1.7.1
Date: Tue, 24 Nov 2026 16:43:41 +0000
Message-ID: <592526.c7138114499@nixpkgs.nixlore.dev>
In-Reply-To: <592526@nixpkgs.nixlore.dev>
References: <592526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592526#issuecomment-7138114499
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592526`
Commit: `2bb8e228527b6a46a18b1384f65f52966d7791e9`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rapidraw

---

rapidraw
<pre>          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-subvti3.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-ucmpdi2.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-ucmpti2.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_flag_clear.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_flag_clear_explicit.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_flag_test_and_set.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_flag_test_and_set_explicit.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_signal_fence.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: object file (/nix/store/pmc98966cmc88rqv7mx9cx3r8blpmkvl-rustc-1.99.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-0d5edfcc24a6cec2.rlib(a3796dcdb85f496f-atomic_thread_fence.o)) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: dylib (/nix/store/jl4944j3nmddd7mvqg4dd56v9mfkig5b-aws-lc-5.14.0/lib/libcrypto-awslc.dylib) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: dylib (/nix/store/qgsm5x3qpw41gq4mqlw13vla6i9z8qg5-onnxruntime-1.27.1/lib/libonnxruntime.dylib) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: dylib (/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib/libiconv.dylib) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: dylib (/nix/store/n6r9h29fl1nl2yym40g9vbp0ad12jp3b-gettext-1.0/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.0)
          ld: warning: dylib (/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib/libcharset.1.dylib) was built for newer macOS version (14.0) than being linked (13.0)
          ld: can&#x27;t write to output file: /nix/var/nix/b/6rqr8fwxrsa1ymrgk8gk15gcad/source/target/aarch64-apple-darwin/release/deps/RapidRAW-1cc97fffa9d3c419, errno=28 for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `RapidRAW` (bin &quot;RapidRAW&quot;) due to 1 previous error
       Error failed to build app: failed to build app</pre>
