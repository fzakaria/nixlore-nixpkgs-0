From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update arcan
Date: Fri, 24 Oct 2025 05:24:01 +0000
Message-ID: <436263.c3441108251@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263#issuecomment-3441108251
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436263`
Commit: [`14cf8de0a024601ef30a0df266960bd7e8b9b998`](https://github.com/NixOS/nixpkgs/commit/14cf8de0a024601ef30a0df266960bd7e8b9b998) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14cf8de0a024601ef30a0df266960bd7e8b9b998..pull/436263/head))
Merge: [`8003421e28a6f4a3fb837006b10d1ca7530b6223`](https://github.com/NixOS/nixpkgs/commit/8003421e28a6f4a3fb837006b10d1ca7530b6223)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18770357940

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- pipeworld-wrapped
- prio-wrapped
- xarcan

  :white_check_mark: 2 packages built:

- cat9
- durden

---

Error logs: `x86_64-linux`

arcan
<pre>[ 36%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/huf_compress.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_literals.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_sequences.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_superblock.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_double_fast.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_fast.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_lazy.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_ldm.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_opt.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstdmt_compress.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/huf_decompress.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_ddict.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress_block.c.o
[ 39%] Linking C shared library libarcan_a12.so
[ 39%] Built target arcan_a12
[ 39%] Linking C static library libsqlite3.a
[ 39%] Built target sqlite3
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- pipeworld-wrapped
- prio-wrapped
- xarcan

  :white_check_mark: 2 packages built:

- cat9
- durden

---

Error logs: `aarch64-linux`

arcan
<pre>make[1]: *** Waiting for unfinished jobs....
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_literals.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_sequences.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_superblock.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_double_fast.c.o
[ 37%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_fast.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_lazy.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_ldm.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_opt.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstdmt_compress.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/huf_decompress.c.o
[ 38%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_ddict.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress_block.c.o
[ 39%] Linking C shared library libarcan_a12.so
[ 39%] Built target arcan_a12
[ 39%] Linking C static library libsqlite3.a
[ 39%] Built target sqlite3
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cat9
- durden

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cat9
- durden
