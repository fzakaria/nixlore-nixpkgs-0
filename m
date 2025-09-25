From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nchat: 5.9.15 -> 5.10.15
Date: Thu, 25 Sep 2025 11:38:01 +0000
Message-ID: <445063.c3333535202@nixpkgs.nixlore.dev>
In-Reply-To: <445063@nixpkgs.nixlore.dev>
References: <445063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445063#issuecomment-3333535202
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445063`
Commit: [`3a1320cf19b2564b41333853a21b2780f372274e`](https://github.com/NixOS/nixpkgs/commit/3a1320cf19b2564b41333853a21b2780f372274e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a1320cf19b2564b41333853a21b2780f372274e..pull/445063/head))
Merge: [`ba76226ff0d6ac5b0008c52709ffe11b10eac37d`](https://github.com/NixOS/nixpkgs/commit/ba76226ff0d6ac5b0008c52709ffe11b10eac37d)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18005708393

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
<pre>make[1]: *** Waiting for unfinished jobs....
[ 28%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/SharedSlice.cpp.o
[ 28%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/Slice.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/StackAllocator.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/Status.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/StringBuilder.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/tests.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/Time.cpp.o
[ 29%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/Timer.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/tl_parsers.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/translit.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/TsCerr.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/TsFileLog.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/TsLog.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/unicode.cpp.o
[ 30%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/utf8.cpp.o
[ 31%] Building CXX object lib/tgchat/ext/td/tdutils/CMakeFiles/tdutils.dir/td/utils/MimeType.cpp.o
[ 31%] Linking CXX static library ../../../../libtdutils.a
[ 31%] Built target tdutils
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nchat

---

Error logs: `aarch64-darwin`

nchat
<pre>[ 31%] Linking CXX shared library ../libwmchat.dylib
Undefined symbols for architecture arm64:
  &quot;_SecTrustCopyCertificateChain&quot;, referenced from:
      _crypto/x509/internal/macos.x509_SecTrustCopyCertificateChain_trampoline.abi0 in libcgowm.a(go.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/wmchat/CMakeFiles/wmchat.dir/build.make:106: lib/libwmchat.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:2666: lib/wmchat/CMakeFiles/wmchat.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uiscreen.cpp.o
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uistatusview.cpp.o
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uitextinputdialog.cpp.o
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uitopview.cpp.o
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uiview.cpp.o
[ 31%] Building CXX object CMakeFiles/nchat.dir/src/uiviewbase.cpp.o
[ 32%] Linking CXX executable bin/nchat
[ 32%] Built target nchat
[ 32%] Linking CXX static library ../../../libtdapi.a
[ 32%] Built target tdapi
make: *** [Makefile:136: all] Error 2</pre>
