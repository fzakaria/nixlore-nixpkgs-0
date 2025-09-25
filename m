From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 5.9.15 -> 5.10.15
Date: Thu, 25 Sep 2025 10:47:00 +0000
Message-ID: <445525.c3333368735@nixpkgs.nixlore.dev>
In-Reply-To: <445525@nixpkgs.nixlore.dev>
References: <445525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445525#issuecomment-3333368735
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445525`
Commit: [`1334d619e7c117ff2d75315e7325a32c2cfff27c`](https://github.com/NixOS/nixpkgs/commit/1334d619e7c117ff2d75315e7325a32c2cfff27c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1334d619e7c117ff2d75315e7325a32c2cfff27c..pull/445525/head))
Merge: [`f65ef35a13dbf2afc896588dcfe82a1ff4289ec9`](https://github.com/NixOS/nixpkgs/commit/f65ef35a13dbf2afc896588dcfe82a1ff4289ec9)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18004478404

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nchat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nchat

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nchat

---

Error logs: `x86_64-darwin`

nchat
<pre>[ 31%] Built target duchat
[ 31%] Building CXX object lib/tgchat/ext/td/tdactor/CMakeFiles/tdactor.dir/td/actor/ConcurrentScheduler.cpp.o
2 warnings generated.
[ 32%] Linking CXX shared library ../libwmchat.dylib
Undefined symbols for architecture x86_64:
  &quot;_SecTrustCopyCertificateChain&quot;, referenced from:
      _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in libcgowm.a(go.o)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/wmchat/CMakeFiles/wmchat.dir/build.make:106: lib/libwmchat.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2701: lib/wmchat/CMakeFiles/wmchat.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 32%] Building CXX object lib/tgchat/ext/td/tdactor/CMakeFiles/tdactor.dir/td/actor/impl/Scheduler.cpp.o
[ 32%] Building CXX object lib/tgchat/ext/td/tdactor/CMakeFiles/tdactor.dir/td/actor/MultiPromise.cpp.o
[ 33%] Building CXX object lib/tgchat/ext/td/tdactor/CMakeFiles/tdactor.dir/td/actor/MultiTimeout.cpp.o
[ 33%] Linking CXX static library ../../../../libtdactor.a
[ 33%] Built target tdactor
[ 33%] Linking CXX static library ../../../libtdapi.a
[ 33%] Built target tdapi
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nchat

---

Error logs: `aarch64-darwin`

nchat
<pre>clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/wmchat/CMakeFiles/wmchat.dir/build.make:106: lib/libwmchat.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2701: lib/wmchat/CMakeFiles/wmchat.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 33%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/CheckSharedSecret.cpp.o
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/DecryptedKey.cpp.o
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/e2e_api.cpp.o
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/EncryptedKey.cpp.o
[ 34%] Linking CXX static library ../../../libtdapi.a
[ 34%] Built target tdapi
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/EncryptedStorage.cpp.o
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/Keys.cpp.o
[ 34%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/MessageEncryption.cpp.o
[ 35%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/Mnemonic.cpp.o
[ 35%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/QRHandshake.cpp.o
[ 35%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/td/e2e/Trie.cpp.o
[ 35%] Building CXX object lib/tgchat/ext/td/tde2e/CMakeFiles/tde2e.dir/__/td/generate/auto/td/telegram/e2e_api.cpp.o
[ 35%] Linking CXX static library ../../../../libtde2e.a
[ 35%] Built target tde2e
make: *** [Makefile:136: all] Error 2</pre>
