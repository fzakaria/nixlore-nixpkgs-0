From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ng-log: init at 0.8.2; glog: move to glog_0_7; deprecate glog
Date: Wed, 17 Sep 2025 19:03:39 +0000
Message-ID: <443790.c3304221893@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790#issuecomment-3304221893
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443790 --package fbthrift --package fizz --package buildbox --package wdt --package natron --package dragonflydb --package folly --package watchman --package colmap --package librime --package edencommon --package wangle --package arrow-cpp --package dwarfs`
Commit: `d62fc0fa7edb09b1810262dff25c99d15a47e92c`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- buildbox
- dragonflydb
- dwarfs
- edencommon
- edencommon.dev (edencommon.dev.dev)
- fbthrift
- fbthrift.lib (fbthrift.lib.lib)
- fizz
- fizz.bin (fizz.bin.bin, fizz.bin.dev)
- fizz.dev (fizz.dev.bin, fizz.dev.dev)
- folly
- folly.dev (folly.dev.dev)
- librime
- wangle
- wangle.dev (wangle.dev.dev)
- watchman
- wdt

  :white_check_mark: 1 package built:

- arrow-cpp

---

Error logs: `x86_64-linux`

buildbox
<pre>/build/source/common/buildboxcommon_logging.cpp:214:37: error: &#x27;GLOG_FATAL&#x27; is not a member of &#x27;google&#x27;; did you mean &#x27;NGLOG_FATAL&#x27;?
  214 |     FLAGS_stderrthreshold = google::GLOG_FATAL;
      |                                     ^~~~~~~~~~
      |                                     NGLOG_FATAL
[86/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_logging_commandline.cpp.o
[87/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_localcasstageddirectory.cpp.o
[88/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_metricnames.cpp.o
[89/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_notify.cpp.o
[90/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_logstreamreader.cpp.o
[91/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_hardlinkstager.cpp.o
[92/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_objectsubdirsfdstore.cpp.o
[93/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_lrulocalcas.cpp.o
[94/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_logstreamwriter.cpp.o
[95/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_localexecutionclient.cpp.o
[96/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_platformutils.cpp.o
[97/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_protojsonutils.cpp.o
[98/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_mergeutil.cpp.o
[99/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_merklize.cpp.o
[100/289] Building CXX object common/CMakeFiles/common.dir/buildboxcommon_casclient.cpp.o
ninja: build stopped: subcommand failed.</pre>

dragonflydb
<pre>Hunk #22 succeeded at 1776 (offset -35 lines).
Hunk #23 FAILED at 1840.
Hunk #24 FAILED at 1894.
Hunk #25 FAILED at 2241.
Hunk #26 FAILED at 2341.
Hunk #27 FAILED at 2657.
Hunk #28 FAILED at 2676.
21 out of 28 hunks FAILED -- saving rejects to file src/logging.cc.rej
patching file src/raw_logging.cc
Hunk #1 FAILED at 123.
1 out of 1 hunk FAILED -- saving rejects to file src/raw_logging.cc.rej
patching file src/utilities.cc
Hunk #1 FAILED at 141.
1 out of 1 hunk FAILED -- saving rejects to file src/utilities.cc.rej
patching file src/vlog_is_on.cc
Hunk #1 FAILED at 43.
Hunk #2 FAILED at 60.
Hunk #3 succeeded at 116 with fuzz 2 (offset -16 lines).
Hunk #4 succeeded at 149 (offset -16 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/vlog_is_on.cc.rej</pre>

dwarfs
<pre>make[2]: *** [CMakeFiles/dwarfs_folly_lite.dir/build.make:303: CMakeFiles/dwarfs_folly_lite.dir/folly/folly/json/json.cpp.o] Error 1
[ 26%] Built target ricepp_fallback
[ 26%] Built target ricepp_bmi2
[ 26%] Built target ricepp_bmi2_avx512
[ 26%] Linking CXX static library libricepp.a
[ 26%] Built target ricepp
[ 26%] Building CXX object ricepp/CMakeFiles/ricepp_test.dir/test/byteorder_test.cpp.o
[ 26%] Building CXX object ricepp/CMakeFiles/ricepp_test.dir/test/codec_test.cpp.o
[ 26%] Building CXX object ricepp/CMakeFiles/ricepp_test.dir/test/bitstream_test.cpp.o
make[1]: *** [CMakeFiles/Makefile2:651: CMakeFiles/dwarfs_folly_lite.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 26%] Linking CXX executable ricepp_test
[ 26%] Built target ricepp_test
[ 28%] Linking CXX static library ../../../lib/libcompiler.a
[ 28%] Built target compiler
[ 30%] Linking CXX static library ../../../lib/libwhisker.a
[ 30%] Built target whisker
[ 32%] Linking CXX static library ../../../lib/libcompiler_lib.a
[ 32%] Built target compiler_lib
make: *** [Makefile:166: all] Error 2</pre>

folly
<pre>      |                                                                                                             ^
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/logging.h:49:113: note: &#x27;#pragma message: &lt;glog/logging.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/logging.h&gt; instead.&#x27;
   49 |     &quot;&lt;glog/logging.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/logging.h&gt; instead.&quot;)
      |                                                                                                                 ^
[169/996] Building CXX object CMakeFiles/folly_base.dir/folly/io/HugePages.cpp.o
In file included from /nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/logging.h:44,
                 from /build/source/folly/io/IOBuf.h:34,
                 from /build/source/folly/gen/File.h:22,
                 from /build/source/folly/io/HugePages.cpp:39:
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/log_severity.h:40:123: note: &#x27;#pragma message: &lt;glog/log_severity.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/log_severity.h&gt; instead.&#x27;
   40 |     &quot;&lt;glog/log_severity.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/log_severity.h&gt; instead.&quot;)
      |                                                                                                                           ^
In file included from /nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/logging.h:45:
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/types.h:38:109: note: &#x27;#pragma message: &lt;glog/types.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/types.h&gt; instead.&#x27;
   38 |     &quot;&lt;glog/types.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/types.h&gt; instead.&quot;)
      |                                                                                                             ^
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/glog/logging.h:49:113: note: &#x27;#pragma message: &lt;glog/logging.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/logging.h&gt; instead.&#x27;
   49 |     &quot;&lt;glog/logging.h&gt; is deprecated and will be removed in ng-log 0.9.0. Please use &lt;ng-log/logging.h&gt; instead.&quot;)
      |                                                                                                                 ^
ninja: build stopped: subcommand failed.</pre>

librime
<pre>/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/ng-log/logging.h:686:1:   required from here
  686 | DEFINE_CHECK_OP_IMPL(Check_EQ, ==)
      | ^
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/ng-log/logging.h:659:25: error: &#x27;MakeCheckOpValueString&#x27; was not declared in this scope; did you mean &#x27;nglog::internal::MakeCheckOpValueString&#x27;?
  659 |   MakeCheckOpValueString(comb.ForVar1(), v1);
      |   ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
      |   nglog::internal::MakeCheckOpValueString
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/ng-log/logging.h:601:13: note: &#x27;nglog::internal::MakeCheckOpValueString&#x27; declared here
  601 | inline void MakeCheckOpValueString(std::ostream* os, const T&amp; v) {
      |             ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/ng-log/logging.h:660:25: error: &#x27;MakeCheckOpValueString&#x27; was not declared in this scope, and no declarations were found by argument-dependent lookup at the point of instantiation
  660 |   MakeCheckOpValueString(comb.ForVar2(), v2);
      |   ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/nix/store/4zz9b009xsg30ps3d8danh640j7h2j4q-ng-log-0.8.2/include/ng-log/logging.h:659:25: note: &#x27;MakeCheckOpValueString&#x27; declared here, later in the translation unit
  659 |   MakeCheckOpValueString(comb.ForVar1(), v1);
      |   ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
make[2]: *** [plugins/librime-lua-0-unstable-2025-07-07/CMakeFiles/rime-lua-objs.dir/build.make:135: plugins/librime-lua-0-unstable-2025-07-07/CMakeFiles/rime-lua-objs.dir/src/table_translator.cc.o] Error 1
make[2]: *** [plugins/librime-lua-0-unstable-2025-07-07/CMakeFiles/rime-lua-objs.dir/build.make:149: plugins/librime-lua-0-unstable-2025-07-07/CMakeFiles/rime-lua-objs.dir/src/types.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:287: plugins/librime-lua-0-unstable-2025-07-07/CMakeFiles/rime-lua-objs.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
