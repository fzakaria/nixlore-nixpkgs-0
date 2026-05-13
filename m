From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] term39: init at 1.5.1
Date: Wed, 13 May 2026 13:44:43 +0000
Message-ID: <496895.c4441625686@nixpkgs.nixlore.dev>
In-Reply-To: <496895@nixpkgs.nixlore.dev>
References: <496895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496895#issuecomment-4441625686
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you take a look at this? Does it work on your system?
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496895`
Commit: `e067ff4fa8ddcb2300d036d8779c0e22522a8935`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- term39

---

Error logs: `x86_64-linux`

term39
<pre>   Compiling nom v7.1.3
   Compiling rustix v1.1.2
   Compiling crc32fast v1.5.0
   Compiling either v1.15.0
   Compiling serde v1.0.228
   Compiling itertools v0.12.1
warning: clang-sys@1.8.1: could not execute `llvm-config` one or more times, if the LLVM_CONFIG_PATH environment variable is set to a full path to valid `llvm-config` executable it will be used to try to find an instance of `libclang` on your system: &quot;couldn&#x27;t execute `llvm-config --prefix` (path=llvm-config) (error: No such file or directory (os error 2))&quot;
error: failed to run custom build command for `clang-sys v1.8.1`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/clang-sys-5d546fb212fe32b8/build-script-build` (exit status: 101)
  --- stdout
  cargo:warning=could not execute `llvm-config` one or more times, if the LLVM_CONFIG_PATH environment variable is set to a full path to valid `llvm-config` executable it will be used to try to find an instance of `libclang` on your system: &quot;couldn&#x27;t execute `llvm-config --prefix` (path=llvm-config) (error: No such file or directory (os error 2))&quot;

  --- stderr

  thread &#x27;main&#x27; (697) panicked at /build/term39-1.5.1-vendor/source-registry-0/clang-sys-1.8.1/build/dynamic.rs:225:45:
  called `Result::unwrap()` on an `Err` value: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.so&#x27;, &#x27;libclang-*.so&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
