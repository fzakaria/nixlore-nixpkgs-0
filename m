From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sun, 29 Mar 2026 04:43:34 +0000
Message-ID: <500850.c4149422651@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4149422651
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500850`
Commit: [`79ed1370497bfa9b6c5789bdb9b7ef47cf607563`](https://github.com/NixOS/nixpkgs/commit/79ed1370497bfa9b6c5789bdb9b7ef47cf607563) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79ed1370497bfa9b6c5789bdb9b7ef47cf607563..pull/500850/head))
Merge: [`67780b5e79d38df9d7e0d56983ffced094664396`](https://github.com/NixOS/nixpkgs/commit/67780b5e79d38df9d7e0d56983ffced094664396)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23700846767

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- transmission_4-mac
- transmission_4-qt (transmission_4-qt5)

  :white_check_mark: 4 packages built:

- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt6

---

Error logs: `x86_64-darwin`

transmission_4-mac
<pre>[  2%] Building CXX object tests/gtest/CMakeFiles/gtestall.dir/__/__/third-party/googletest/googletest/src/gtest_main.cc.o
[  2%] Built target MadlerCrcany
[  3%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/app.cc.o
[  3%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/converters.cc.o
[  3%] Building CXX object macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2THQJZP5I2KVO/Foundation-3JLKLI9ZJRNDV.pcm&#x27;: &#x27;No such file or directory&#x27;
In file included from /nix/build/nix-11449-3748800766/source/macosx/VDKQueue/VDKQueue.mm:22:
/nix/build/nix-11449-3748800766/source/macosx/VDKQueue/VDKQueue.h:93:9: fatal error: could not build module &#x27;Foundation&#x27;
   93 | #import &lt;Foundation/Foundation.h&gt;
      |  ~~~~~~~^
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2THQJZP5I2KVO/Darwin-L7QD2OEAWTJK.pcm&#x27;: &#x27;No such file or directory&#x27;
3 errors generated.
make[2]: *** [macosx/VDKQueue/CMakeFiles/vdkqueue.dir/build.make:79: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:837: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Linking CXX static library libtransmission-app.a
[  3%] Built target transmission-app
[  3%] Linking CXX static library libgtestall.a
[  3%] Built target gtestall
make: *** [Makefile:166: all] Error 2</pre>

transmission_4-qt
<pre>make[1]: *** [CMakeFiles/Makefile2:673: qt/CMakeFiles/transmission-qt.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 96%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-files-test.cc.o
[ 96%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-magnet-test.cc.o
[ 97%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-metainfo-test.cc.o
/nix/build/nix-11449-3748800769/source/tests/libtransmission/torrent-metainfo-test.cc:256:99: warning: code will never be executed [-Wunreachable-code]
  256 |     auto const src_filename = tr_pathbuf{ LIBTRANSMISSION_TEST_ASSETS_DIR &quot;/bad-utf8-path.torrent&quot;sv };
      |                                                                                                   ^~
[ 97%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-queue-test.cc.o
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrents-test.cc.o
1 warning generated.
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/tr-peer-info-test.cc.o
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/utils-test.cc.o
[ 99%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/values-test.cc.o
[ 99%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/variant-test.cc.o
[100%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/watchdir-test.cc.o
[100%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/web-utils-test.cc.o
[100%] Linking CXX executable libtransmission-test
[100%] Built target libtransmission-test
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- transmission_4-mac
- transmission_4-qt (transmission_4-qt5)

  :white_check_mark: 4 packages built:

- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt6

---

Error logs: `aarch64-darwin`

transmission_4-mac
<pre>[  2%] Linking C static library libMadlerCrcany.a
[  2%] Built target MadlerCrcany
[  3%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/app.cc.o
[  3%] Building CXX object libtransmission-app/CMakeFiles/transmission-app.dir/converters.cc.o
[  3%] Building CXX object macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2OO6LJ0PHHCQ1/Foundation-3RVXCON1IKJGS.pcm&#x27;: &#x27;No such file or directory&#x27;
In file included from /nix/build/nix-19107-1455013241/source/macosx/VDKQueue/VDKQueue.mm:22:
/nix/build/nix-19107-1455013241/source/macosx/VDKQueue/VDKQueue.h:93:9: fatal error: could not build module &#x27;Foundation&#x27;
   93 | #import &lt;Foundation/Foundation.h&gt;
      |  ~~~~~~~^
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2OO6LJ0PHHCQ1/Darwin-2TNE4UKCUMBN2.pcm&#x27;: &#x27;No such file or directory&#x27;
3 errors generated.
make[2]: *** [macosx/VDKQueue/CMakeFiles/vdkqueue.dir/build.make:79: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/VDKQueue.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:837: macosx/VDKQueue/CMakeFiles/vdkqueue.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Linking CXX static library libtransmission-app.a
[  3%] Built target transmission-app
[  3%] Linking CXX static library libgtestall.a
[  3%] Built target gtestall
make: *** [Makefile:166: all] Error 2</pre>

transmission_4-qt
<pre>[ 95%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/subprocess-test.cc.o
[ 96%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/timer-test.cc.o
[ 96%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-files-test.cc.o
[ 96%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-magnet-test.cc.o
[ 97%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-metainfo-test.cc.o
[ 97%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrent-queue-test.cc.o
/nix/build/nix-19107-1455013243/source/tests/libtransmission/torrent-metainfo-test.cc:256:99: warning: code will never be executed [-Wunreachable-code]
  256 |     auto const src_filename = tr_pathbuf{ LIBTRANSMISSION_TEST_ASSETS_DIR &quot;/bad-utf8-path.torrent&quot;sv };
      |                                                                                                   ^~
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/torrents-test.cc.o
1 warning generated.
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/tr-peer-info-test.cc.o
[ 98%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/utils-test.cc.o
[ 99%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/values-test.cc.o
[ 99%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/variant-test.cc.o
[100%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/watchdir-test.cc.o
[100%] Building CXX object tests/libtransmission/CMakeFiles/libtransmission-test.dir/web-utils-test.cc.o
[100%] Linking CXX executable libtransmission-test
[100%] Built target libtransmission-test
make: *** [Makefile:166: all] Error 2</pre>
