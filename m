From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.24.1 -> 0.28.1
Date: Sat, 20 Sep 2025 15:51:04 +0000
Message-ID: <431020.c3315066551@nixpkgs.nixlore.dev>
In-Reply-To: <431020@nixpkgs.nixlore.dev>
References: <431020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431020#issuecomment-3315066551
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431020`
Commit: [`e245c66223a15737681e500edb94de665744dfaa`](https://github.com/NixOS/nixpkgs/commit/e245c66223a15737681e500edb94de665744dfaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e245c66223a15737681e500edb94de665744dfaa..pull/431020/head))
Merge: [`0bd173581b9094d9aedd4a8e0bbe9eabce2eb0dd`](https://github.com/NixOS/nixpkgs/commit/0bd173581b9094d9aedd4a8e0bbe9eabce2eb0dd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17881751327

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mint

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mint

---

Error logs: `aarch64-linux`

mint
<pre>[10/13] Semantic (cleanup)
[10/13] Semantic (cleanup)
[11/13] Semantic (recursive struct check)
[11/13] Semantic (recursive struct check)
[12/13] Codegen (crystal)
[12/13] Codegen (crystal)
[13/13] Codegen (bc+obj)
[13/13] [0/1] Codegen (bc+obj)
[13/13] [1/1] Codegen (bc+obj)
[13/13] [1/1] Codegen (bc+obj)
[14/13] Codegen (linking)
gcc _main.o3.o -o /build/source/bin/mint  -rdynamic -L/nix/store/0z57pi5xisbrfqw3dx4y5w9w04hdbcdv-boehm-gc-8.2.8/lib -L/nix/store/llc05p798waq7pnfnhmqsiz4b1l079rx-pcre2-10.44/lib -L/nix/store/8h74bn9n930iib09jhrv7dklrx400v7r-libevent-2.1.12/lib -L/nix/store/wmdfyp1w1032zdw17ifh6ki4x125546s-libyaml-0.2.5/lib -L/nix/store/7432dh2mawhlg0wxx59jihwcjhydl7ha-zlib-1.3.1/lib -L/nix/store/azd6jvsdlajqnmryyr02wkspmb7i4hvg-libxml2-2.14.5/lib -L/nix/store/rzlvprd99wlbiv2wsqgp23kmxhkm1yfr-openssl-3.5.1/lib -L/nix/store/azd6jvsdlajqnmryyr02wkspmb7i4hvg-libxml2-2.14.5/lib -lxml2 `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libssl || printf %s &#x27;-lssl -lcrypto&#x27;` `command -v pkg-config &gt; /dev/null &amp;&amp; pkg-config --libs --silence-errors libcrypto || printf %s &#x27;-lcrypto&#x27;` -lz -L/nix/store/llc05p798waq7pnfnhmqsiz4b1l079rx-pcre2-10.44/lib -lpcre2-8 -lm -L/nix/store/0z57pi5xisbrfqw3dx4y5w9w04hdbcdv-boehm-gc-8.2.8/lib -lgc -lpthread -ldl -lpthread -lpthread -ldl
[14/13] Codegen (linking)

buildPhase completed in 2 minutes 54 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
.................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................Duplicate large block deallocation of 0xfffff55c0000
Duplicate large block deallocation
Process terminated abnormally</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mint

---

Error logs: `x86_64-darwin`

mint
<pre>[0x1023c304e] *String::Builder#resize_to_capacity&lt;Int32&gt;:Pointer(UInt8) +30 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023c2f9e] *String::Builder#increase_capacity_by&lt;Int32&gt;:(Pointer(UInt8) | Nil) +190 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023c2e85] *String::Builder#write&lt;Slice(UInt8)&gt;:Nil +85 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023c3124] *String::Builder#write_string&lt;Slice(UInt8)&gt;:Nil +68 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023866cc] *String#to_s&lt;String::Builder&gt;:Nil +60 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023c32bc] *String::Builder@IO#&lt;&lt;&lt;String&gt;:String::Builder +28 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023a776a] *String#indent:String +330 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x102cfe2f1] *Mint::Render::Terminal#snippet&lt;Mint::Error::SnippetData&gt;:Nil +273 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1024bebae] *Mint::Error#to_terminal:IO+ +798 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1023493f5] ~procProc(Nil)@spec/errors_spec.cr:8 +261 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x10257d046] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +246 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x10257cf2f] *Spec::Example#run:Nil +1839 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1025192cc] *Spec::RootContext@Spec::Context#internal_run:Nil +124 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x10251924a] *Spec::RootContext#run:Nil +26 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1024ec004] *Spec::CLI#execute_examples:Nil +52 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1022fb9eb] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/mhjllqsl5d1xrmz4qzyh3cdlvm0jf5y7-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +91 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1024addfc] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +492 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x102453651] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +33 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1024535b6] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +102 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp
[0x1022aa48b] main +27 in /nix/build/nix-build-mint-0.27.0.drv-32711-178668562/source/.crystal/crystal-run-spec.tmp</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mint

---

Error logs: `aarch64-darwin`

mint
<pre>[0x1051dac54] *Mint::TypeChecker#resolve&lt;Mint::Ast::Block&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1680 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x1051d83f8] *Mint::TypeChecker#check_function&lt;Mint::Ast::Function&gt;:Mint::TypeChecker::Type +80 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x1051d83a0] *Mint::TypeChecker#check&lt;Mint::Ast::Function&gt;:Mint::TypeChecker::Type +12 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x1051d71a0] *Mint::TypeChecker#resolve&lt;Mint::Ast::Function&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1668 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x1051cd484] *Mint::TypeChecker#check&lt;Mint::Ast::Component&gt;:Mint::TypeChecker::Type +4796 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x1051ea7ec] *Mint::TypeChecker#resolve&lt;Mint::Ast::Component&gt;:(Mint::TypeChecker::Record | Mint::TypeChecker::Type | Mint::TypeChecker::Variable) +1656 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x105204ca8] *Mint::TypeChecker#check&lt;Mint::Ast, Array(String)&gt;:Mint::TypeChecker::Type +1652 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x105204620] *Mint::TypeChecker#check&lt;Array(String)&gt;:Mint::TypeChecker::Artifacts +40 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x10519e364] *Mint::TypeChecker::check&lt;Mint::Ast&gt;:Mint::TypeChecker::Artifacts +56 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104aff6d8] ~procProc(Nil)@spec/errors_spec.cr:8 +248 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104d12ae8] *Spec::Example#internal_run&lt;Time::Span, Proc(Nil)&gt;:(Array(Spec::Result) | Nil) +228 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104d129d8] *Spec::Example#run:Nil +1932 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104cae4bc] *Spec::RootContext@Spec::Context#internal_run:Nil +152 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104cae418] *Spec::RootContext#run:Nil +28 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104c82374] *Spec::CLI#execute_examples:Nil +48 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104a9eb58] ~procProc(Int32, (Exception | Nil), Nil)@/nix/store/fpaki9sfq5113y8yqj103q3jlmj0p9qs-crystal-1.16.3-lib/crystal/spec/dsl.cr:212 +108 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104c4a020] *Crystal::AtExitHandlers::run&lt;Int32, (Exception+ | Nil)&gt;:Int32 +476 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104bf3b9c] *Crystal::exit&lt;Int32, (Exception+ | Nil)&gt;:Int32 +40 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104bf3ae8] *Crystal::main&lt;Int32, Pointer(Pointer(UInt8))&gt;:Int32 +112 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp
[0x104a37cb4] main +32 in /nix/build/nix-build-mint-0.27.0.drv-4995-2192797353/source/.crystal/crystal-run-spec.tmp</pre>
