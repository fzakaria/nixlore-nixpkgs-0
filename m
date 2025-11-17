From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.datatable: unstable-2022-12-15 -> 1.1.0
Date: Mon, 17 Nov 2025 03:25:07 +0000
Message-ID: <462456.c3539804213@nixpkgs.nixlore.dev>
In-Reply-To: <462456@nixpkgs.nixlore.dev>
References: <462456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462456#issuecomment-3539804213
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462456`
Commit: `de5014fc0a59bb6ac31601aaba0efe7d7d9dc7c5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.datatable
- python313Packages.datatable.dist

  :white_check_mark: 2 packages built:

- python312Packages.datatable
- python312Packages.datatable.dist

---

Error logs: `x86_64-linux`

python313Packages.datatable
<pre>    Compiling src/core/read/chunk_coordinates.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/read/chunk_coordinates.cc -o build/build/read/chunk_coordinates.o
    Compiling src/core/expr/head_reduce.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/expr/head_reduce.cc -o build/build/expr/head_reduce.o
    Compiling src/core/parallel/thread_job.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/parallel/thread_job.cc -o build/build/parallel/thread_job.o
    Compiling src/core/models/dt_linearmodel_base.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/models/dt_linearmodel_base.cc -o build/build/models/dt_linearmodel_base.o
    Compiling src/core/python/bool.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/python/bool.cc -o build/build/python/bool.o
    Compiling src/core/parallel/python_lock.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/parallel/python_lock.cc -o build/build/parallel/python_lock.o
    Compiling src/core/models/dt_ftrl_base.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/models/dt_ftrl_base.cc -o build/build/models/dt_ftrl_base.o
    Compiling src/core/parallel/api_primitives.cc: gcc -fdiagnostics-color=always -Isrc/core -isystem /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/include/python3.13 -std=c++14 -fPIC -pthread -g2 -O3 -Wall -Wno-unused-value -Wno-unknown-pragmas -c src/core/parallel/api_primitives.cc -o build/build/parallel/api_primitives.o
+==== ERRORS &amp; WARNINGS ========
|
| src/core/python/obj.cc: In member function ‘std::size_t py::_obj::get_sizeof() const’:
| src/core/python/obj.cc:1194:10: error: ‘_PySys_GetSizeOf’ was not declared in this scope
|  1194 |   return _PySys_GetSizeOf(v);
|       |          ^~~~~~~~~~~~~~~~
|
+===============================
Error compiling _datatable

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
