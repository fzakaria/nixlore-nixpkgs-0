From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.24.1 -> 0.28.1
Date: Thu, 14 Aug 2025 19:56:40 +0000
Message-ID: <431020.c3189708304@nixpkgs.nixlore.dev>
In-Reply-To: <431020@nixpkgs.nixlore.dev>
References: <431020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431020#issuecomment-3189708304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431020`
Commit: `1f1b5765267df8ef364853a3b3e559d1d6437509`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mint

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mint

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mint

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mint

---

Error logs: `x86_64-linux`

mint
<pre>[0x114ff6b] *Mint::TypeChecker#resolve<Mint::Ast::Function>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1947 in /build/source/.crystal/crystal-run-spec.tmp
[0x1145921] *Mint::TypeChecker#check<Mint::Ast::Component>:Mint::TypeChecker::Type +6449 in /build/source/.crystal/crystal-run-spec.tmp
[0x1165551] *Mint::TypeChecker#resolve<Mint::Ast::Component>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1921 in /build/source/.crystal/crystal-run-spec.tmp
[0x117f880] *Mint::TypeChecker#check<Mint::Ast, Array(String)>:Mint::TypeChecker::Type +1840 in /build/source/.crystal/crystal-run-spec.tmp
[0x1185378] *Mint::TypeChecker#check:Mint::TypeChecker::Artifacts +56 in /build/source/.crystal/crystal-run-spec.tmp
[0xa22f37] ~procProc(Nil) +311 in /build/source/.crystal/crystal-run-spec.tmp
[0xc6fdac] *Spec::Example#internal_run<Time::Span, Proc(Nil)>:(Array(Spec::Result) | Nil) +268 in /build/source/.crystal/crystal-run-spec.tmp
[0xc6fc70] *Spec::Example#run:Nil +1968 in /build/source/.crystal/crystal-run-spec.tmp
[0xc043d8] *Spec::RootContext +136 in /build/source/.crystal/crystal-run-spec.tmp
[0xc04343] *Spec::RootContext#run:Nil +19 in /build/source/.crystal/crystal-run-spec.tmp
[0xbd354d] *Spec::CLI#execute_examples:Nil +45 in /build/source/.crystal/crystal-run-spec.tmp
[0x9c94df] ~procProc(Int32, (Exception | Nil), Nil) +95 in /build/source/.crystal/crystal-run-spec.tmp
[0xb8dbcd] *Crystal::AtExitHandlers::run<Int32, (Exception+ | Nil)>:Int32 +541 in /build/source/.crystal/crystal-run-spec.tmp
[0xb2af53] *Crystal::exit<Int32, (Exception+ | Nil)>:Int32 +35 in /build/source/.crystal/crystal-run-spec.tmp
[0xb2ae9e] *Crystal::main<Int32, Pointer(Pointer(UInt8))>:Int32 +110 in /build/source/.crystal/crystal-run-spec.tmp
[0x981f4b] main +27 in /build/source/.crystal/crystal-run-spec.tmp
[0x7ffff722a4d8] ?? +140737339630808 in /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
[0x7ffff722a59b] __libc_start_main +139 in /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
[0x966bd5] _start +37 in /build/source/.crystal/crystal-run-spec.tmp
[0x0] ???</pre>

---

Error logs: `aarch64-linux`

mint
<pre>source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
baked_file_system: checking...
admiral: checking...
dotenv: checking...
markd: checking...
ansi-escapes: checking...
Dependencies are satisfied
mkdir /build/source/bin
Building: mint
crystal build -o /build/source/bin/mint src/mint.cr --verbose --release --progress
Read from remote host aarch64-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

---

Error logs: `x86_64-darwin`

mint
<pre>[0x104f86b72] *Mint::TypeChecker#resolve<Mint::Ast::Block>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1858 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f84245] *Mint::TypeChecker#check_function<Mint::Ast::Function>:Mint::TypeChecker::Type +101 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f841d9] *Mint::TypeChecker#check<Mint::Ast::Function>:Mint::TypeChecker::Type +9 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f83124] *Mint::TypeChecker#resolve<Mint::Ast::Function>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1844 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f79645] *Mint::TypeChecker#check<Mint::Ast::Component>:Mint::TypeChecker::Type +5909 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f96ee8] *Mint::TypeChecker#resolve<Mint::Ast::Component>:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1816 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104faf2d8] *Mint::TypeChecker#check<Mint::Ast, Array(String)>:Mint::TypeChecker::Type +1688 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104faec25] *Mint::TypeChecker#check<Array(String)>:Mint::TypeChecker::Artifacts +37 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104f484d3] *Mint::TypeChecker::check<Mint::Ast>:Mint::TypeChecker::Artifacts +51 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x1048a2997] ~procProc(Nil)@spec/errors_spec.cr:8 +231 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104ad65c6] *Spec::Example#internal_run<Time::Span, Proc(Nil)>:(Array(Spec::Result) | Nil) +246 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104ad64af] *Spec::Example#run:Nil +1839 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104a7289c] *Spec::RootContext@Spec::Context#internal_run:Nil +124 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104a7281a] *Spec::RootContext#run:Nil +26 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104a455d4] *Spec::CLI#execute_examples:Nil +52 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x1048556ab] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/gyazdvb1g1v6qsqhrk4696g6bll7nng5-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +91 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x104a0742c] *Crystal::AtExitHandlers::run<Int32, (Exception+ | Nil)>:Int32 +492 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x1049acc41] *Crystal::exit<Int32, (Exception+ | Nil)>:Int32 +33 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x1049acba6] *Crystal::main<Int32, Pointer(Pointer(UInt8))>:Int32 +102 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp
[0x10480430b] main +27 in /private/tmp/nix-build-mint-0.26.0.drv-1/source/.crystal/crystal-run-spec.tmp</pre>

---

Error logs: `aarch64-darwin`

mint
<pre>[0x103138bb8] *Array(Mint::Ast::Node+)@Array(T)::new<Int32>:Array(Mint::Ast::Node+) +100 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x103138af8] *Array(Mint::Ast::Node+)@Array(T)#[]?<Int32, Int32>:(Array(Mint::Ast::Node+) | Nil) +460 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1031388fc] *Array(Mint::Ast::Node+)@Array(T)#[]<Int32, Int32>:Array(Mint::Ast::Node+) +40 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1031388c8] *Array(Mint::Ast::Node+)@Array(T)#[]<Range(Int32, Int32)>:Array(Mint::Ast::Node+) +204 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1030b42ac] *Mint::Parser#function:(Mint::Ast::Function | Nil) +5124 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x103104b8c] *Mint::Parser#component:(Mint::Ast::Component | Nil) +1344 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1030ae6dc] *Mint::Parser#parse:Nil +372 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1030ae400] *Mint::Parser::parse?<String, String>:(Mint::Ast | Mint::Error) +44 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x1030ae398] *Mint::Parser::parse<String, String>:Mint::Ast +32 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102dbb4b8] ~procProc(Nil)@spec/errors_spec.cr:8 +184 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102fce780] *Spec::Example#internal_run<Time::Span, Proc(Nil)>:(Array(Spec::Result) | Nil) +228 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102fce670] *Spec::Example#run:Nil +1932 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102f6a18c] *Spec::RootContext@Spec::Context#internal_run:Nil +152 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102f6a0e8] *Spec::RootContext#run:Nil +28 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102f3e054] *Spec::CLI#execute_examples:Nil +48 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102d5b4dc] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/m8vv9vggdriq31fpx048ain5vkbrfjy0-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +108 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102f05dc0] *Crystal::AtExitHandlers::run<Int32, (Exception+ | Nil)>:Int32 +476 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102eaf928] *Crystal::exit<Int32, (Exception+ | Nil)>:Int32 +40 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102eaf874] *Crystal::main<Int32, Pointer(Pointer(UInt8))>:Int32 +112 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp
[0x102cf48ec] main +32 in /private/tmp/nix-build-mint-0.26.0.drv-0/source/.crystal/crystal-run-spec.tmp</pre>
