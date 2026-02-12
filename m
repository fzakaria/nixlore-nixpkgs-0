From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: fix broken download link after recompiling, upgrade to 0.9.14
Date: Thu, 12 Feb 2026 21:12:20 +0000
Message-ID: <450515.c3893414333@nixpkgs.nixlore.dev>
In-Reply-To: <450515@nixpkgs.nixlore.dev>
References: <450515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450515#issuecomment-3893414333
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[  1%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/zeromem.c.o
[  2%] Linking C executable ../../build/test-kill.bin
/build/sagittarius-0.9.14/ext/process/test-sem.c: In function 'ipc':
/build/sagittarius-0.9.14/ext/process/test-sem.c:19:3: warning: ignoring return value of 'ftruncate' dec
lared with attribute 'warn_unused_result' [-Wunused-result]
   19 |   ftruncate(fd, 4096);
      |   ^~~~~~~~~~~~~~~~~~~
[  3%] Linking C executable ../../build/test-shm.bin
[  4%] Linking C executable ../../build/test-proc.bin
[  4%] Linking C executable ../../build/test-sem.bin
[  5%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/error_to_string.c.o
[  5%] Linking C shared library ../../build/test-lib.so
[  5%] Built target test-kill
[  5%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/burn_stack.c.o
[  5%] Building C object build/src/CMakeFiles/sagittarius.dir/string.c.o
[  5%] Built target test-shm
[  5%] Built target test-sem
[  5%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/mem_neq.c.o
[  5%] Built target test-proc
[  5%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/copy_or_zeromem.c.o
[  5%] Building C object build/src/CMakeFiles/sagittarius.dir/symbol.c.o
[  5%] Building C object build/src/CMakeFiles/sagittarius.dir/vector.c.o
[  5%] Built target test-lib
[  6%] Building C object build/src/CMakeFiles/sagittarius.dir/number.c.o
[  7%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt.c.o
[  7%] Building C object build/src/CMakeFiles/sagittarius.dir/file.c.o
[  7%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_argchk.c
.o
[  7%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_fsa.c.o
In file included from /build/sagittarius-0.9.14/src/number.c:99:
/build/sagittarius-0.9.14/src/roundeven.inc:34:22: error: static declaration of 'roundeven' follows non-
static declaration
   34 | static inline double roundeven(double v)
      |                      ^~~~~~~~~
In file included from /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/features.h:5
24,
                 from /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/libc-he
ader-start.h:33,
                 from /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/string.h:26,
                 from /build/sagittarius-0.9.14/src/number.c:30:
/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/mathcalls.h:399:1: note: prev
ious declaration of 'roundeven' with type 'double(double)'
  399 | __MATHCALLX (roundeven,, (_Mdouble_ __x), (__const__));
      | ^~~~~~~~~~~
[  7%] Building C object build/src/CMakeFiles/sagittarius.dir/bytevector.c.o
[  7%] Building C object build/src/CMakeFiles/sagittarius.dir/subr.c.o
[  7%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_cipher_d
```
