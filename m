From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: 3.3.3 -> 3.3.4
Date: Mon, 31 Aug 2026 04:49:16 +0000
Message-ID: <558180.c5473867606@nixpkgs.nixlore.dev>
In-Reply-To: <558180@nixpkgs.nixlore.dev>
References: <558180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558180#issuecomment-5473867606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558180`
Commit: `183af272c421765dd686a6798228475fe105a8e2`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- angr-management
- instawow
- ossia-score
- owocr
- paperless-ngx
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- python313Packages.epitran
- python313Packages.panphon
- python314Packages.cltk
- python314Packages.epitran
- python314Packages.panphon
- rimsort

  :white_check_mark: 123 packages built:

- apostrophe
- atomic-operator
- babeldoc
- calibre-web
- carburetor
- changedetection-io
- creds
- eyewitness
- frigate
- gnome-pass-search-provider
- graphify
- gruut
- home-assistant-custom-components.closest_intent
- ibus-engines.uniemoji
- inventree
- inventree-part-import
- knowsmore
- mealie
- minimax-mcp
- mokuro
- mov-cli
- mvt
- nocturne
- osc-cli
- pdfding
- poetry
- puddletag
- pynitrokey
- pyradio
- python313Packages.attacut
- python313Packages.autofaiss
- python313Packages.avwx-engine
- python313Packages.cleo
- python313Packages.cltk
- python313Packages.codecarbon
- python313Packages.comicapi
- python313Packages.deepface
- python313Packages.executorch
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.gdsfactory
- python313Packages.gruut
- python313Packages.jarowinkler
- python313Packages.jiwer
- python313Packages.kfactory
- python313Packages.levenshtein
- python313Packages.llama-stack-client
- python313Packages.manga-ocr
- python313Packages.nkdfu
- python313Packages.paddleocr
- python313Packages.pdf2docx
- python313Packages.pydeprecate
- python313Packages.pynitrokey
- python313Packages.pytorch-bench
- python313Packages.rapidfuzz
- python313Packages.rigour
- python313Packages.ssg
- python313Packages.stix2
- python313Packages.supervision
- python313Packages.syncedlyrics
- python313Packages.thefuzz
- python313Packages.torchao
- python313Packages.trackers
- python313Packages.translate-toolkit
- python313Packages.translation-finder
- python313Packages.trytond
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured
- python313Packages.unstructured-inference
- python313Packages.videocr
- python313Packages.weblate-language-data
- python313Packages.wiktextract
- python314Packages.attacut
- python314Packages.autofaiss
- python314Packages.avwx-engine
- python314Packages.cleo
- python314Packages.codecarbon
- python314Packages.comicapi
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.gruut
- python314Packages.jarowinkler
- python314Packages.jiwer
- python314Packages.levenshtein
- python314Packages.llama-stack-client
- python314Packages.manga-ocr
- python314Packages.nkdfu
- python314Packages.pdf2docx
- python314Packages.pydeprecate
- python314Packages.pynitrokey
- python314Packages.pytorch-bench
- python314Packages.rapidfuzz
- python314Packages.rigour
- python314Packages.ssg
- python314Packages.stix2
- python314Packages.supervision
- python314Packages.syncedlyrics
- python314Packages.thefuzz
- python314Packages.trackers
- python314Packages.translate-toolkit
- python314Packages.translation-finder
- python314Packages.trytond
- python314Packages.unstructured
- python314Packages.unstructured-inference
- python314Packages.videocr
- python314Packages.weblate-language-data
- python314Packages.wiktextract
- rapidfuzz-cpp
- spotdl
- streamcontroller
- streamrip
- tandoor-recipes
- tauon
- tractor
- trytond
- typ2docx
- ulauncher
- unstructured-api
- weblate
- whichllm
- wordbook
- xsstrike

---

Error logs: `x86_64-linux`

ossia-score
<pre>/nix/store/w021fbcg4z6vxihnp6gb6vijyifl051f-clang-wrapper-21.1.8/bin/clang++ -DBOOST_ASIO_HAS_STD_INVOKE_RESULT=1 -DBOOST_MATH_DISABLE_FLOAT128=1 -DBOOST_NO_RTTI=1 -DFMT_SHARED -DLIBREMIDI_ALSA -DLIBREMIDI_HAS_JACK_GET_VERSION -DLIBREMIDI_HAS_UDEV -DLIBREMIDI_JACK -DLIBREMIDI_KEYBOARD -DLIBREMIDI_PIPEWIRE -DLIBREMIDI_PIPEWIRE_UMP -DLIBREMIDI_USE_BOOST -DLIBREMIDI_WEAKJACK -DOSSIA_DISABLE_QT_PLUGIN -DOSSIA_EXPORTS -DQT_CORE_LIB -DQT_DISABLE_DEPRECATED_BEFORE=0x0609ff -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_SERIALPORT_LIB -DQT_WEBSOCKETS_LIB -DRAPIDJSON_HAS_STDSTRING=1 -DSERVUS_USE_AVAHI_CLIENT -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DSPDLOG_SHARED_LIB -DTINYSPLINE_DOUBLE_PRECISION -I/build/source/build/3rdparty/libossia/src -I/build/source/3rdparty/libossia/src -I/build/source/3rdparty/libossia/src/ossia-qt -I/build/source/3rdparty/libossia/3rdparty/verdigris/src -I/build/source/3rdparty/libossia/3rdparty/Flicks -I/build/source/3rdparty/libossia/3rdparty/magic_enum/include -I/build/source/3rdparty/libossia/3rdparty/Servus/servus/.. -I/build/source/3rdparty/libossia/3rdparty/rnd/include -I/build/source/build/3rdparty/libossia/3rdparty/rnd -isystem /build/source/3rdparty/libossia/3rdparty/exprtk -isystem /build/source/3rdparty/libossia/3rdparty/libremidi/include -isystem /build/source/3rdparty/libossia/3rdparty -isystem /nix/store/rm0fnbgacda8p36am4n9a03rq83zj942-pipewire-1.6.8-dev/include/pipewire-0.3 -isystem /nix/store/rm0fnbgacda8p36am4n9a03rq83zj942-pipewire-1.6.8-dev/include/spa-0.2 -isystem /build/source/3rdparty/libossia/3rdparty/readerwriterqueue -isystem /build/source/3rdparty/libossia/3rdparty/weakjack -isystem /build/source/3rdparty/libossia/3rdparty/oscpack -isystem /build/source/3rdparty/libossia/3rdparty/websocketpp -isystem /nix/store/fx21gyydnjdcy7r3ricmsq1iijdivdwl-qtdeclarative-6.11.2/include/QtQml -isystem /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtCore -isystem /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/mkspecs/linux-g++ -isystem /nix/store/fx21gyydnjdcy7r3ricmsq1iijdivdwl-qtdeclarative-6.11.2/include/QtQmlIntegration -isystem /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtNetwork -isystem /nix/store/lz5yjp9g07pyd8if0a2v5y37vhbhbwfb-qtwebsockets-6.11.2/include/QtWebSockets -isystem /nix/store/jaxszki7zmxi8mpqrnf87dslz18q0cbx-qtserialport-6.11.2/include/QtSerialPort -isystem /nix/store/r8yajgyp53gwa83zyxp8wb2yk0d7l9wq-sdl2-compat-2.32.70-dev/include/SDL2 -isystem /build/source/3rdparty/libossia/3rdparty/async-mqtt5/include -isystem /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui -isystem /build/source/3rdparty/libossia/3rdparty/compile-time-regular-expressions/include -isystem /build/source/3rdparty/libossia/3rdparty/nano-signal-slot/include -isystem /build/source/3rdparty/libossia/3rdparty/mdspan/include -isystem /build/source/3rdparty/libossia/3rdparty/tuplet/include -isystem /build/source/3rdparty/libossia/3rdparty/concurrentqueue -isystem /build/source/3rdparty/libossia/3rdparty/rapidjson/include -isystem /build/source/3rdparty/libossia/3rdparty/SmallFunction/smallfun/include -isystem /build/source/3rdparty/libossia/3rdparty/span/include -isystem /build/source/3rdparty/libossia/3rdparty/unordered_dense/include -isystem /build/source/3rdparty/libossia/3rdparty/dr_libs -isystem /build/source/3rdparty/libossia/3rdparty/PerlinNoise -std=c++2b  -O3 -DNDEBUG -std=gnu++23 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -Wno-gnu-anonymous-struct -Wno-nested-anon-types -Wno-dtor-name -Wno-null-conversion -Wno-error=missing-exception-spec -Wno-sign-compare -Wno-c2y-extensions -fopenmp-simd -mcx16 -w -fno-math-errno -Wno-gnu-statement-expression -Wno-four-char-constants -Wno-cast-align -Wno-unused-local-typedef -Wall -Wextra -Wno-unused-parameter -Wno-unknown-pragmas -Wno-missing-braces -Wnon-virtual-dtor -pedantic -Wunused -Woverloaded-virtual -pipe -Werror=return-type -Werror=trigraphs -Wmissing-field-initializers -Wmisleading-indentation -Wno-gnu-statement-expression-from-macro-expansion -Wno-c99-extensions -fPIC -MD -MT 3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx.o -MF 3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx.o.d -o 3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx.o -c /build/source/build/3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx
In file included from /build/source/build/3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx:22:
In file included from /build/source/3rdparty/libossia/src/ossia/network/domain/detail/domain_impl.cpp:6:
/build/source/3rdparty/libossia/src/ossia/network/value/format_value.hpp:15:29: error: no template named &#x27;is_container_adaptor_like&#x27;; did you mean &#x27;is_container_adaptor&#x27;?
   15 | template &lt;typename T&gt; class is_container_adaptor_like&lt;boost::container::flat_set&lt;T&gt;&gt;
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                             is_container_adaptor
/nix/store/aw39jk2a8smrzxmmhij8m0cdgprjjzxj-fmt-12.2.0-dev/include/fmt/ranges.h:777:30: note: &#x27;is_container_adaptor&#x27; declared here
  777 | template &lt;typename T&gt; struct is_container_adaptor {
      |                              ^
In file included from /build/source/build/3rdparty/libossia/src/CMakeFiles/ossia.dir/Unity/unity_0_cxx.cxx:22:
In file included from /build/source/3rdparty/libossia/src/ossia/network/domain/detail/domain_impl.cpp:6:
/build/source/3rdparty/libossia/src/ossia/network/value/format_value.hpp:15:29: error: class template partial specialization of &#x27;is_container_adaptor&#x27; not in a namespace enclosing &#x27;v12&#x27;
   15 | template &lt;typename T&gt; class is_container_adaptor_like&lt;boost::container::flat_set&lt;T&gt;&gt;
      |                             ^
/nix/store/aw39jk2a8smrzxmmhij8m0cdgprjjzxj-fmt-12.2.0-dev/include/fmt/ranges.h:777:30: note: explicitly specialized declaration is here
  777 | template &lt;typename T&gt; struct is_container_adaptor {
      |                              ^
2 errors generated.
ninja: build stopped: subcommand failed.</pre>

python313Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 861, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/7jydrdpxlsqjdlrxxxy15i5vw4bad4rs-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 849, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 65 tests in 3.199s

FAILED (failures=12, errors=4, skipped=2)</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 63 tests in 5.671s

FAILED (failures=10, errors=3, skipped=2)</pre>
