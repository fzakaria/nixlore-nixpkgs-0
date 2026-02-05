From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_22.llvm: skip empty environment test on darwin
Date: Thu, 05 Feb 2026 23:52:14 +0000
Message-ID: <487407.c3857031349@nixpkgs.nixlore.dev>
In-Reply-To: <487407@nixpkgs.nixlore.dev>
References: <487407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487407#issuecomment-3857031349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487407`
Commit: `bd098138058696750ef3cb6eecfc6181710f012f`

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- lldb_22 (llvmPackages_22.lldb)
- lldb_22.dev (llvmPackages_22.lldb.dev)
- llvmPackages_22.lldbPlugins.llef
- tests.cc-wrapper.llvmTests.llvmPackages_22.clang
- tests.cc-wrapper.supported

  :white_check_mark: 65 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- bolt_22 (llvmPackages_22.bolt)
- bolt_22.dev (llvmPackages_22.bolt.dev)
- clang_22 (llvmPackages_22.clang, llvmPackages_22.systemLibcxxClang)
- coverage-reporter
- crystal (crystal_1_19)
- crystal.bin (crystal_1_19.bin)
- crystal.lib (crystal_1_19.lib)
- crystal2nix
- crystalline
- flang_22 (llvmPackages_22.flang)
- gi-crystal
- icr
- invidious
- kakoune-cr
- lld_22 (llvmPackages_22.lld)
- lld_22.dev (llvmPackages_22.lld.dev)
- lld_22.lib (llvmPackages_22.lld.lib)
- llvmPackages_22.bintools
- llvmPackages_22.bintools-unwrapped
- llvmPackages_22.bintoolsNoLibc
- llvmPackages_22.clang-manpages
- llvmPackages_22.clang-tools
- llvmPackages_22.libclang (llvmPackages_22.clang-unwrapped)
- llvmPackages_22.libclang.dev (llvmPackages_22.clang-unwrapped.dev)
- llvmPackages_22.libclang.lib (llvmPackages_22.clang-unwrapped.lib)
- llvmPackages_22.libclang.python (llvmPackages_22.clang-unwrapped.python)
- llvmPackages_22.clangNoLibcNoRt (llvmPackages_22.clangNoCompilerRt)
- llvmPackages_22.clangNoCompilerRtWithLibc
- llvmPackages_22.clangNoLibc (llvmPackages_22.clangNoLibcWithBasicRt)
- llvmPackages_22.clangNoLibcxx (llvmPackages_22.clangWithLibcAndBasicRt)
- llvmPackages_22.clangUseLLVM
- llvmPackages_22.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_22.compiler-rt (llvmPackages_22.compiler-rt-libc)
- llvmPackages_22.compiler-rt.dev (llvmPackages_22.compiler-rt-libc.dev)
- llvmPackages_22.compiler-rt-no-libc
- llvmPackages_22.compiler-rt-no-libc.dev
- llvmPackages_22.libcxx
- llvmPackages_22.libcxx.dev
- llvmPackages_22.libcxxClang
- llvmPackages_22.libcxxStdenv
- llvm_22 (llvmPackages_22.llvm)
- llvm_22.dev (llvmPackages_22.llvm.dev)
- llvm_22.lib (llvmPackages_22.llvm.lib)
- llvm_22.python (llvmPackages_22.llvm.python)
- llvmPackages_22.libstdcxxClang
- llvmPackages_22.libunwind
- llvmPackages_22.libunwind.dev
- llvmPackages_22.lldb-manpages
- llvmPackages_22.llvm-manpages
- llvmPackages_22.mlir
- llvmPackages_22.mlir.dev
- llvmPackages_22.openmp
- llvmPackages_22.openmp.dev
- llvmPackages_22.stdenv
- lucky-cli
- mint
- oq
- shards
- tests.cc-wrapper.llvmTests.llvmPackages_22.libcxx
- thicket
- tmuxPlugins.fingers

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- lldb_22 (llvmPackages_22.lldb)
- lldb_22.dev (llvmPackages_22.lldb.dev)
- llvmPackages_22.lldbPlugins.llef
- tests.cc-wrapper.llvmTests.llvmPackages_22.clang
- tests.cc-wrapper.supported

  :white_check_mark: 65 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- bolt_22 (llvmPackages_22.bolt)
- bolt_22.dev (llvmPackages_22.bolt.dev)
- clang_22 (llvmPackages_22.clang, llvmPackages_22.systemLibcxxClang)
- coverage-reporter
- crystal (crystal_1_19)
- crystal.bin (crystal_1_19.bin)
- crystal.lib (crystal_1_19.lib)
- crystal2nix
- crystalline
- flang_22 (llvmPackages_22.flang)
- gi-crystal
- icr
- invidious
- kakoune-cr
- lld_22 (llvmPackages_22.lld)
- lld_22.dev (llvmPackages_22.lld.dev)
- lld_22.lib (llvmPackages_22.lld.lib)
- llvmPackages_22.bintools
- llvmPackages_22.bintools-unwrapped
- llvmPackages_22.bintoolsNoLibc
- llvmPackages_22.clang-manpages
- llvmPackages_22.clang-tools
- llvmPackages_22.libclang (llvmPackages_22.clang-unwrapped)
- llvmPackages_22.libclang.dev (llvmPackages_22.clang-unwrapped.dev)
- llvmPackages_22.libclang.lib (llvmPackages_22.clang-unwrapped.lib)
- llvmPackages_22.libclang.python (llvmPackages_22.clang-unwrapped.python)
- llvmPackages_22.clangNoLibcNoRt (llvmPackages_22.clangNoCompilerRt)
- llvmPackages_22.clangNoCompilerRtWithLibc
- llvmPackages_22.clangNoLibc (llvmPackages_22.clangNoLibcWithBasicRt)
- llvmPackages_22.clangNoLibcxx (llvmPackages_22.clangWithLibcAndBasicRt)
- llvmPackages_22.clangUseLLVM
- llvmPackages_22.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_22.compiler-rt (llvmPackages_22.compiler-rt-libc)
- llvmPackages_22.compiler-rt.dev (llvmPackages_22.compiler-rt-libc.dev)
- llvmPackages_22.compiler-rt-no-libc
- llvmPackages_22.compiler-rt-no-libc.dev
- llvmPackages_22.libcxx
- llvmPackages_22.libcxx.dev
- llvmPackages_22.libcxxClang
- llvmPackages_22.libcxxStdenv
- llvm_22 (llvmPackages_22.llvm)
- llvm_22.dev (llvmPackages_22.llvm.dev)
- llvm_22.lib (llvmPackages_22.llvm.lib)
- llvm_22.python (llvmPackages_22.llvm.python)
- llvmPackages_22.libstdcxxClang
- llvmPackages_22.libunwind
- llvmPackages_22.libunwind.dev
- llvmPackages_22.lldb-manpages
- llvmPackages_22.llvm-manpages
- llvmPackages_22.mlir
- llvmPackages_22.mlir.dev
- llvmPackages_22.openmp
- llvmPackages_22.openmp.dev
- llvmPackages_22.stdenv
- lucky-cli
- mint
- oq
- shards
- tests.cc-wrapper.llvmTests.llvmPackages_22.libcxx
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-darwin`

lldb_22
<pre>-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/__init__.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/symbolication.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/in_call_stack.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/lldb-argdumper
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/diagnose_unwind.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/__init__.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/diagnose_nsstring.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/crashlog_scripted_process.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/__init__.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap/heap_find.cpp
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap/Makefile
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/crashlog.py
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/lua/5.3
-- Installing: /nix/store/36d6j7bv015zwy34f996pqxk3lqclcrr-lldb-22.1.0-rc2/lib/../lib/lua/5.3/lldb.so
install: cannot stat &#x27;../tools/lldb-dap/package.json&#x27;: No such file or directory</pre>

tests.cc-wrapper.llvmTests.llvmPackages_22.clang
<pre>  -cxx-isystem
  /nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1
  -fmacro-prefix-map=/nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1
  -L/nix/store/m1b3qng16xx4cdfb4yljm40b79ail4yz-Csu-88/lib
  -L/nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/lib
  -L/nix/store/i1dz412sq1bhnpasnzsnsgqh2641igm1-compiler-rt-libc-22.1.0-rc2/lib
  -L/nix/store/bsjpklfjwllnky52ysw56hmnhvk3vqan-libiconv-109.100.2/lib
  -L/nix/store/7sdmj54n4l3k97rqf141rvk4sfrl5wrk-libresolv-91/lib
  -L/nix/store/nf6vzasv783y4lwb6bywfbl9f0479w36-libsbuf-14.1.0/lib
  -L/nix/store/h2nkhfj9q2c5s2wgy1j475syvsas8rac-libutil-72/lib
  -L/nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/lib
  -L/nix/store/i1dz412sq1bhnpasnzsnsgqh2641igm1-compiler-rt-libc-22.1.0-rc2/lib
  -L/nix/store/bsjpklfjwllnky52ysw56hmnhvk3vqan-libiconv-109.100.2/lib
  -L/nix/store/7sdmj54n4l3k97rqf141rvk4sfrl5wrk-libresolv-91/lib
  -L/nix/store/nf6vzasv783y4lwb6bywfbl9f0479w36-libsbuf-14.1.0/lib
  -L/nix/store/h2nkhfj9q2c5s2wgy1j475syvsas8rac-libutil-72/lib
  -L/nix/store/w4986351zag2dzlrrkrlrhlxxkd5vqrs-libSystem-B/lib
  -L/nix/store/9f7fhwal6yq0v7pi9wawrlc8ym9y5v7c-clang-22.1.0-rc2-lib/lib
  -L/nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/lib
clang: error: no such file or directory: &#x27;/nix/store/67wha8zjsqzlfcrfpchrdyis6l72lwas-libcxx-20.1.0+apple-sdk-26.0/lib/libc++.a&#x27;</pre>

---

Error logs: `aarch64-darwin`

lldb_22
<pre>-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/__init__.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/symbolication.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/utils/in_call_stack.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/lldb-argdumper
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/diagnose_unwind.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/__init__.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/diagnose/diagnose_nsstring.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/crashlog_scripted_process.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/__init__.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap/heap_find.cpp
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/heap/Makefile
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/python3.13/site-packages/lldb/macosx/crashlog.py
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/lua/5.3
-- Installing: /nix/store/g6gn2xxmifhmm1zk00wf2s7g94b013p1-lldb-22.1.0-rc2/lib/../lib/lua/5.3/lldb.so
install: cannot stat &#x27;../tools/lldb-dap/package.json&#x27;: No such file or directory</pre>

tests.cc-wrapper.llvmTests.llvmPackages_22.clang
<pre>  -fmacro-prefix-map=/nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev
  -cxx-isystem
  /nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1
  -fmacro-prefix-map=/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-20.1.0+apple-sdk-26.0/include/c++/v1
  -L/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/lib
  -L/nix/store/c3gwvksk8pn4aq87nnsqmraylcx98zpp-compiler-rt-libc-22.1.0-rc2/lib
  -L/nix/store/7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2/lib
  -L/nix/store/4hpcjvhb67525swy4q2m38x1w3vkviy7-libresolv-91/lib
  -L/nix/store/3mlggyj4gwlmf75xaiassyvlxm0qkxh5-libsbuf-14.1.0/lib
  -L/nix/store/6jgm4f9h9cgbwhcjdrp6a5j35awji902-libutil-72/lib
  -L/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/lib
  -L/nix/store/c3gwvksk8pn4aq87nnsqmraylcx98zpp-compiler-rt-libc-22.1.0-rc2/lib
  -L/nix/store/7h6icyvqv6lqd0bcx41c8h3615rjcqb2-libiconv-109.100.2/lib
  -L/nix/store/4hpcjvhb67525swy4q2m38x1w3vkviy7-libresolv-91/lib
  -L/nix/store/3mlggyj4gwlmf75xaiassyvlxm0qkxh5-libsbuf-14.1.0/lib
  -L/nix/store/6jgm4f9h9cgbwhcjdrp6a5j35awji902-libutil-72/lib
  -L/nix/store/6mp7w55mz9frcya56aqzny2y7d6pi9ws-libSystem-B/lib
  -L/nix/store/5ysbraq5zgxfch75zyrkbbkxzf9rmd4k-clang-22.1.0-rc2-lib/lib
  -L/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/lib
clang: error: no such file or directory: &#x27;/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/lib/libc++.a&#x27;</pre>
