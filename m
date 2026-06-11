From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Thu, 11 Jun 2026 07:50:31 +0000
Message-ID: <528303.c4678368225@nixpkgs.nixlore.dev>
In-Reply-To: <528303@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#issuecomment-4678368225
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528303`
Commit: [`883a9919083ad888bd7f8f0c1d17ef7d6309c4ff`](https://github.com/NixOS/nixpkgs/commit/883a9919083ad888bd7f8f0c1d17ef7d6309c4ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/883a9919083ad888bd7f8f0c1d17ef7d6309c4ff..pull/528303/head))
Merge: [`c94c281d5a2da895014f4f9c1047928dd41491cd`](https://github.com/NixOS/nixpkgs/commit/c94c281d5a2da895014f4f9c1047928dd41491cd)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/27328465076

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---

python313Packages.tilelang
<pre>    libtvm_ffi.so -&gt; found: /nix/store/qvplcywba9rjzwnfnph277mg51kj1yxi-python3.13-apache-tvm-ffi-0.1.12/lib/python3.13/site-packages/tvm_ffi/lib
    libstdc++.so.6 -&gt; found: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/qvplcywba9rjzwnfnph277mg51kj1yxi-python3.13-apache-tvm-ffi-0.1.12/lib/python3.13/site-packages/tvm_ffi/lib:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/6p587rv4lg4c2p2faylqcj77rnmhi8b6-python3.13-tilelang-0.1.10/lib/python3.13/site-packages/tilelang/lib/tilelang_cython_wrapper.abi3.so
    libstdc++.so.6 -&gt; found: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tilelang
terminate called after throwing an instance of &#x27;tvm::ffi::Error&#x27;
  what():  TypeAttr `__ffi_repr__` is already registered for type index 130. To update the stored value, register a mutable container (e.g., Dict/List) once and mutate it in place on subsequent calls.
/nix/store/c0nsc99agjjjipgk72zncp54l42xbf37-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 14684 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.tilelang
<pre>    libtvm_ffi.so -&gt; found: /nix/store/h3n7b5wc25pp993jcc3qxbkj4yp8waa6-python3.14-apache-tvm-ffi-0.1.12/lib/python3.14/site-packages/tvm_ffi/lib
    libstdc++.so.6 -&gt; found: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/h3n7b5wc25pp993jcc3qxbkj4yp8waa6-python3.14-apache-tvm-ffi-0.1.12/lib/python3.14/site-packages/tvm_ffi/lib:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/ghcj21617nv28ngwdrb3x62hh18i5mlv-python3.14-tilelang-0.1.10/lib/python3.14/site-packages/tilelang/lib/tilelang_cython_wrapper.abi3.so
    libstdc++.so.6 -&gt; found: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tilelang
terminate called after throwing an instance of &#x27;tvm::ffi::Error&#x27;
  what():  TypeAttr `__ffi_repr__` is already registered for type index 130. To update the stored value, register a mutable container (e.g., Dict/List) once and mutate it in place on subsequent calls.
/nix/store/5igbsmj3c6dvmhrg7r0fbky8161m1dqp-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 14683 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---

python313Packages.tilelang
<pre>setting RPATH to: /nix/store/gmd6igfk8180xw5iddaq5v19bg285023-python3.13-apache-tvm-ffi-0.1.12/lib/python3.13/site-packages/tvm_ffi/lib:/nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib:/nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/0d0mm8f12lm77ajwzpdb5dbbgqrkjbsx-python3.13-tilelang-0.1.10/lib/python3.13/site-packages/tilelang/lib/tilelang_cython_wrapper.abi3.so
    libstdc++.so.6 -&gt; found: /nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib:/nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tilelang
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;tvm::ffi::Error&#x27;
  what():  TypeAttr `__ffi_repr__` is already registered for type index 130. To update the stored value, register a mutable container (e.g., Dict/List) once and mutate it in place on subsequent calls.
/nix/store/1l85p7q36ciw563qbpfnb0mpai5j5dzl-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 14678 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.tilelang
<pre>setting RPATH to: /nix/store/lr83kb00r83grn8kdaik7ay0m0964lyp-python3.14-apache-tvm-ffi-0.1.12/lib/python3.14/site-packages/tvm_ffi/lib:/nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib:/nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/ffzvk0dbsjgw1w15fdjj8mkbkxk099nr-python3.14-tilelang-0.1.10/lib/python3.14/site-packages/tilelang/lib/tilelang_cython_wrapper.abi3.so
    libstdc++.so.6 -&gt; found: /nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/7a3zsvzzm9ki2r3w2cl0mx12zjicinkj-gcc-15.2.0-lib/lib:/nix/store/l5ypyhyv1df633ldrdj8fyhnxaqqw6s7-gcc-15.2.0-libgcc/lib
auto-patchelf: 0 dependencies could not be satisfied
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tilelang
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;tvm::ffi::Error&#x27;
  what():  TypeAttr `__ffi_repr__` is already registered for type index 130. To update the stored value, register a mutable container (e.g., Dict/List) once and mutate it in place on subsequent calls.
/nix/store/l7in8vbin8qbsv6pxxxflla3lh8yfizv-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 14677 Aborted                    (core dumped) ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/rl4kma7jrdrmy725x7369n7wlmdy9is6-python3-3.14.4/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.tilelang
- python314Packages.tilelang

---

python313Packages.tilelang
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15985-3962183723/ in /nix/store/fnvc4vc5y3ach6f99dhgydd31362mwly-python3.13-tilelang-0.1.10-dist...
patching script interpreter paths in /nix/store/fnvc4vc5y3ach6f99dhgydd31362mwly-python3.13-tilelang-0.1.10-dist
checking for references to /nix/build/nix-15985-3962183723/ in /nix/store/6z7ix8gqq3jy92yw0lfhna09g0qc2phf-python3.13-tilelang-0.1.10...
patching script interpreter paths in /nix/store/6z7ix8gqq3jy92yw0lfhna09g0qc2phf-python3.13-tilelang-0.1.10
stripping (with command strip and flags -S) in  /nix/store/6z7ix8gqq3jy92yw0lfhna09g0qc2phf-python3.13-tilelang-0.1.10/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 16 seconds
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tilelang
libc++abi: terminating due to uncaught exception of type tvm::ffi::Error: TypeAttr `__ffi_repr__` is already registered for type index 130. To update the stored value, register a mutable container (e.g., Dict/List) once and mutate it in place on subsequent calls.
/nix/store/1baqj9zxrvm97lnyc60qch4kv8bqz13b-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 17288 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.tilelang
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/build/nix-15985-3962183722/source/3rdparty/tvm
-- Found Python3: /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/bin/python3.14 (found version &quot;3.14.4&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/q9p8bv8f6f8i7ywpciiwdfzrxb97w8mr-z3-4.16.0-python/lib/python3.14/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/build/nix-15985-3962183722/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:461 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
