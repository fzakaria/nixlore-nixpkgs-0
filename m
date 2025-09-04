From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {crystal_1_14,crystal_1_15,crystal_1_16,crystal_1_17}: bump LLVM; crystal_1_11: drop
Date: Thu, 04 Sep 2025 09:44:36 +0000
Message-ID: <439928.c3252847956@nixpkgs.nixlore.dev>
In-Reply-To: <439928@nixpkgs.nixlore.dev>
References: <439928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439928#issuecomment-3252847956
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439928`
Commit: [`32b36d9477f4b9064becab9c50f255658a2eb5c3`](https://github.com/NixOS/nixpkgs/commit/32b36d9477f4b9064becab9c50f255658a2eb5c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32b36d9477f4b9064becab9c50f255658a2eb5c3..pull/439928/head))
Merge: [`82f13744cd78d913347865bd4d91c2a49f4eb6a2`](https://github.com/NixOS/nixpkgs/commit/82f13744cd78d913347865bd4d91c2a49f4eb6a2)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17457692670

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mint

  :white_check_mark: 30 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

mint
<pre>[0x11b0d83] *Mint::Scope::new&lt;Mint::Ast&gt;:Mint::Scope +387 in /build/source/.crystal/crystal-run-spec.tmp
[0x1150a87] *Mint::TypeChecker::Artifacts#initialize&lt;Mint::Ast&gt;:Mint::ReferencesTracker +391 in /build/source/.crystal/crystal-run-spec.tmp
[0x11508ef] *Mint::TypeChecker::Artifacts::new&lt;Mint::Ast&gt;:Mint::TypeChecker::Artifacts +79 in /build/source/.crystal/crystal-run-spec.tmp
[0x10c8209] *Mint::TypeChecker#initialize&lt;Mint::Ast&gt;:Nil +329 in /build/source/.crystal/crystal-run-spec.tmp
[0x10c80b4] *Mint::TypeChecker::new&lt;Mint::Ast&gt;:Mint::TypeChecker +260 in /build/source/.crystal/crystal-run-spec.tmp
[0xa00d00] ~procProc(Nil) +272 in /build/source/.crystal/crystal-run-spec.tmp
[0xc3eb1c] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +268 in /build/source/.crystal/crystal-run-spec.tmp
[0xc3e9e0] *Spec::Example#run:Nil +1968 in /build/source/.crystal/crystal-run-spec.tmp
[0xbd31a8] *Spec::RootContext +136 in /build/source/.crystal/crystal-run-spec.tmp
[0xbd3113] *Spec::RootContext#run:Nil +19 in /build/source/.crystal/crystal-run-spec.tmp
[0xba22dd] *Spec::CLI#execute_examples:Nil +45 in /build/source/.crystal/crystal-run-spec.tmp
[0x9a7f8f] ~procProc(Int32, (Exception | Nil), Nil) +95 in /build/source/.crystal/crystal-run-spec.tmp
[0xb6b04d] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +541 in /build/source/.crystal/crystal-run-spec.tmp
[0xb08363] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +35 in /build/source/.crystal/crystal-run-spec.tmp
[0xb082ae] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +110 in /build/source/.crystal/crystal-run-spec.tmp
[0x960e4b] main +27 in /build/source/.crystal/crystal-run-spec.tmp
[0x7ffff722a4d8] ?? +140737339630808 in /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
[0x7ffff722a59b] __libc_start_main +139 in /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
[0x945b85] _start +37 in /build/source/.crystal/crystal-run-spec.tmp
[0x0] ???</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mint

  :white_check_mark: 27 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-darwin`

mint
<pre>[0x1010ba562] *Mint::TypeChecker#resolve&lt;Mint::Ast::Block&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1858 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010b7c45] *Mint::TypeChecker#check_function&lt;Mint::Ast::Function&gt;:Mint::TypeChecker::Type +101 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010b7bd9] *Mint::TypeChecker#check&lt;Mint::Ast::Function&gt;:Mint::TypeChecker::Type +9 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010b6b24] *Mint::TypeChecker#resolve&lt;Mint::Ast::Function&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1844 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010ad0af] *Mint::TypeChecker#check&lt;Mint::Ast::Component&gt;:Mint::TypeChecker::Type +5855 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010caa28] *Mint::TypeChecker#resolve&lt;Mint::Ast::Component&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1816 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010e2110] *Mint::TypeChecker#check&lt;Mint::Ast&gt;:Mint::TypeChecker::Type +176 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1010e204d] *Mint::TypeChecker#check:Mint::TypeChecker::Artifacts +29 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x10107c301] *Mint::TypeChecker::check&lt;Mint::Ast&gt;:Mint::TypeChecker::Artifacts +17 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1009ed357] ~procProc(Nil)@spec/errors_spec.cr:8 +231 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100c13206] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +246 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100c130ef] *Spec::Example#run:Nil +1839 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100baf4fc] *Spec::RootContext@Spec::Context#internal_run:Nil +124 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100baf47a] *Spec::RootContext#run:Nil +26 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100b821f4] *Spec::CLI#execute_examples:Nil +52 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x1009a073b] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/i8gcl9jshkx8m3hvndf3v63l1bd6f5h5-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +91 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100b511cc] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +492 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100af6971] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +33 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x100af68d6] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +102 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp
[0x10094fa5b] main +27 in /nix/build/nix-build-mint-0.24.1.drv-7138-3990006638/source/.crystal/crystal-run-spec.tmp</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mint

  :white_check_mark: 27 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- crystal (crystal_1_16)
- crystal.bin (crystal_1_16.bin)
- crystal.lib (crystal_1_16.lib)
- crystal2nix
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystal_1_15
- crystal_1_15.bin
- crystal_1_15.lib
- crystal_1_17
- crystal_1_17.bin
- crystal_1_17.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-darwin`

mint
<pre>[0x104e615b0] ~procProc(Int32, Pointer(LibC::SiginfoT), Pointer(Void), Nil)@/nix/store/rq4iz7i3hzzbrihml44cm7k9p9qsaal6-crystal-1.16.3-lib/crystal/crystal/system/unix/signal.cr:173 +276 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x1948b0624] _sigtramp +56 in /usr/lib/system/libsystem_platform.dylib
[0x106c66e64] GC_malloc_kind +60 in /nix/store/vj45pm35d4mvgpl1znlrnwy5sgs30ssm-boehm-gc-8.2.8/lib/libgc.1.dylib
[0x104f36020] *GC::malloc_atomic&lt;UInt64&gt;:Pointer(Void) +84 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104f35fc4] *GC::malloc_atomic&lt;UInt32&gt;:Pointer(Void) +16 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104f134c8] *String#+&lt;Char&gt;:String +372 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x1057ff3bc] *Mint::Render::Terminal::Block#process&lt;String&gt;:Nil +824 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x1057ff078] *Mint::Render::Terminal::Block#text&lt;String&gt;:Nil +52 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x10501a3a0] *Mint::Error#to_terminal:IO+ +740 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104ec4080] ~procProc(Nil)@spec/errors_spec.cr:8 +284 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x1050ce568] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +228 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x1050ce458] *Spec::Example#run:Nil +1932 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x105069f9c] *Spec::RootContext@Spec::Context#internal_run:Nil +152 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x105069ef8] *Spec::RootContext#run:Nil +28 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x10503de10] *Spec::CLI#execute_examples:Nil +48 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104e644b4] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/rq4iz7i3hzzbrihml44cm7k9p9qsaal6-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +108 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x10500e170] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +476 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104fb7c24] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +40 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104fb7b70] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +112 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp
[0x104dfe130] main +32 in /nix/build/nix-build-mint-0.24.1.drv-5406-2194724754/source/.crystal/crystal-run-spec.tmp</pre>
