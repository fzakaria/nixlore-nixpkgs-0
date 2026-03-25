From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2024.1/2596294 -> 2025.2/2907753
Date: Wed, 25 Mar 2026 00:11:15 +0000
Message-ID: <503188.c4122250568@nixpkgs.nixlore.dev>
In-Reply-To: <503188@nixpkgs.nixlore.dev>
References: <503188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503188#issuecomment-4122250568
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503188`
Commit: [`dcbc04642c1a7747fba801e5a425aacaf7e4086e`](https://github.com/NixOS/nixpkgs/commit/dcbc04642c1a7747fba801e5a425aacaf7e4086e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcbc04642c1a7747fba801e5a425aacaf7e4086e..pull/503188/head))
Merge: [`3b9b957d66277e1b7fe2d0afd9f567b24454516f`](https://github.com/NixOS/nixpkgs/commit/3b9b957d66277e1b7fe2d0afd9f567b24454516f)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/23518096377

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- p4
- p4.bin
- p4.dev
- patroni
- patroni.dist
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- p4
- p4.bin
- p4.dev
- patroni
- patroni.dist
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist

---

Error logs: `aarch64-linux`

p4
<pre>MkDir1 bin.unix/objects/blake3
Cc bin.unix/objects/blake3/blake3.o
Cc bin.unix/objects/blake3/blake3_dispatch.o
Cc bin.unix/objects/blake3/blake3_portable.o
Archive bin.unix/libp4script_sqlite.a
ar: `u&#x27; modifier ignored since `D&#x27; is the default (see `U&#x27;)
Ranlib bin.unix/libp4script_sqlite.a
Archive bin.unix/libsupp.a
ar: `u&#x27; modifier ignored since `D&#x27; is the default (see `U&#x27;)
Ranlib bin.unix/libsupp.a
Link bin.unix/p4
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: bin.unix/libsupp.a(blake3_dispatch.o): in function `blake3_hash_many&#x27;:
blake3_dispatch.c:(.text+0x2c): undefined reference to `blake3_hash_many_neon&#x27;
collect2: error: ld returned 1 exit status

gcc -I/nix/store/xfsb2n80l5nv0npkl00l9hsmyhdh24vf-android-zlib-contrib -static-libstdc++ -static-libgcc -o bin.unix/p4  bin.unix/objects/client/clientmain.o bin.unix/objects/client/clientaliases.o bin.unix/objects/client/clientextpackage.o bin.unix/libclient.a bin.unix/librpc.a bin.unix/libp4script_c.a bin.unix/libp4script.a bin.unix/libp4script_curl.a bin.unix/libp4script_sqlite.a bin.unix/libsupp.a bin.unix/libp4mmgr_stub.a /nix/store/yyb4cl1zjddh4kxy6l4i844ddxxakc9f-openssl-3.6.1/lib/libssl.a /nix/store/yyb4cl1zjddh4kxy6l4i844ddxxakc9f-openssl-3.6.1/lib/libcrypto.a -lrt -ldl -lm -Wl,-Bstatic -lstdc++ -Wl,-Bdynamic -l:libstdc++.a -pthread

...failed Link bin.unix/p4 ...
...failed updating 1 target(s)...
...updated 467 target(s)...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- p4
- p4.bin
- p4.dev
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist

---

Error logs: `x86_64-darwin`

p4
<pre>Cc bin.unix/objects/zlib/inffast_chunk.o
Cc bin.unix/objects/zlib/inflate-opt.o
Cc bin.unix/objects/zlib/x86.o
Cc bin.unix/objects/zlib/deflate.o
Cc bin.unix/objects/zlib/inffast_chunk_nossse.o
MkDir1 bin.unix/objects/blake3
As bin.unix/objects/blake3/blake3_avx2_x86-64_unix.o
As bin.unix/objects/blake3/blake3_avx512_x86-64_unix.o
As bin.unix/objects/blake3/blake3_sse2_x86-64_unix.o
As bin.unix/objects/blake3/blake3_sse41_x86-64_unix.o
Cc bin.unix/objects/blake3/blake3.o
Cc bin.unix/objects/blake3/blake3_dispatch.o
Cc bin.unix/objects/blake3/blake3_portable.o
Archive bin.unix/libsupp.a
Ranlib bin.unix/libsupp.a
ranlib: file: bin.unix/libsupp.a(stdhdrs.o) has no symbols
...skipped p4 for lack of libp4script_curl.a...
...failed updating 1 target(s)...
...skipped 2 target(s)...
...updated 476 target(s)...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- p4
- p4.bin
- p4.dev
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist

---

Error logs: `aarch64-darwin`

p4
<pre>Cc bin.unix/objects/zlib/crc32.o
Cc bin.unix/objects/zlib/inffast.o
Cc bin.unix/objects/zlib/inftrees.o
Cc bin.unix/objects/zlib/trees.o
Cc bin.unix/objects/zlib/zutil.o
Cc bin.unix/objects/zlib/deflate.o
Archive bin.unix/libp4mmgr_stub.a
Ranlib bin.unix/libp4mmgr_stub.a
Cc bin.unix/objects/zlib/inflate.o
Cc bin.unix/objects/zlib/simd_stub.o
MkDir1 bin.unix/objects/blake3
Cc bin.unix/objects/blake3/blake3.o
Cc bin.unix/objects/blake3/blake3_dispatch.o
Cc bin.unix/objects/blake3/blake3_portable.o
Archive bin.unix/libsupp.a
Ranlib bin.unix/libsupp.a
...skipped p4 for lack of libp4script_curl.a...
...failed updating 1 target(s)...
...skipped 2 target(s)...
...updated 466 target(s)...</pre>
