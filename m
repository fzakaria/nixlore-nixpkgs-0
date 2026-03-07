From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-01-12 -> 3.7.0-unstable-2026-03-03
Date: Sat, 07 Mar 2026 05:43:08 +0000
Message-ID: <496290.c4015653078@nixpkgs.nixlore.dev>
In-Reply-To: <496290@nixpkgs.nixlore.dev>
References: <496290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496290#issuecomment-4015653078
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496290`
Commit: `4f6e69f718660251e14d230b6a9d4c2a0f6fe70b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- musescore-evolution

---

Error logs: `aarch64-darwin`

musescore-evolution
<pre>/nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/bin/clang++ -DMUSESCORE_REVISION=\&quot;\&quot; -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_GUI_LIB -DQT_HELP_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_PRINTSUPPORT_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_QUICKCONTROLS2_LIB -DQT_QUICKTEMPLATES2_LIB -DQT_QUICKWIDGETS_LIB -DQT_QUICK_LIB -DQT_SQL_LIB -DQT_SVG_LIB -DQT_TESTCASE_BUILDDIR=\&quot;/nix/var/nix/builds/nix-10416-1035229145/source/build\&quot; -DQT_TESTLIB_LIB -DQT_WIDGETS_LIB -DQT_XMLPATTERNS_LIB -DQT_XML_LIB -DTELEMETRY_DISABLED -DZITA_REVERB -I/nix/var/nix/builds/nix-10416-1035229145/source/build/importexport -I/nix/var/nix/builds/nix-10416-1035229145/source/importexport -I/nix/var/nix/builds/nix-10416-1035229145/source/build/importexport/importexport_autogen/include -I/nix/var/nix/builds/nix-10416-1035229145/source -I/nix/var/nix/builds/nix-10416-1035229145/source/build -I/nix/var/nix/builds/nix-10416-1035229145/source/build/thirdparty/freetype/freetype-2.14.1/include -I/nix/var/nix/builds/nix-10416-1035229145/source/thirdparty/freetype/freetype-2.14.1/include -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtCore -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/./mkspecs/macx-clang -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtGui -isystem /nix/store/49rnbvkp4nywgr2pqcmii0dr4sbj9zs7-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtNetwork -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtTest -isystem /nix/store/8lqbhd3y6r1dggc3f23qyrivl6b8lybq-qtdeclarative-5.15.18-dev/include/QtQml -isystem /nix/store/8lqbhd3y6r1dggc3f23qyrivl6b8lybq-qtdeclarative-5.15.18-dev/include/QtQuick -isystem /nix/store/8lqbhd3y6r1dggc3f23qyrivl6b8lybq-qtdeclarative-5.15.18-dev/include/QtQmlModels -isystem /nix/store/04m5kcc8p19zfl8rqpsrrkzr8f87kgqs-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -isystem /nix/store/8lqbhd3y6r1dggc3f23qyrivl6b8lybq-qtdeclarative-5.15.18-dev/include/QtQuickWidgets -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtWidgets -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtXml -isystem /nix/store/30zjwffmw7bnqj1s00lvg53lnb20iwm9-qtxmlpatterns-5.15.18-dev/include/QtXmlPatterns -isystem /nix/store/nahb0g9xxijkq97jcv25y3c7jnf429k3-qtsvg-5.15.18-dev/include/QtSvg -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtSql -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtPrintSupport -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtConcurrent -isystem /nix/store/vcsjdcbpxcas30zmxrlqcz7qrmxfy2d8-qtbase-5.15.18-dev/include/QtOpenGL -isystem /nix/store/nkaaxv8f1c465qabz7219h6brngnh6dh-qttools-5.15.18-dev/include/QtHelp -isystem /nix/store/04m5kcc8p19zfl8rqpsrrkzr8f87kgqs-qtquickcontrols2-5.15.18-dev/include/QtQuickTemplates2 -std=gnu++11 -fPIC -stdlib=libc++ -Wno-inconsistent-missing-override -Wno-deprecated-register -O2 -DNDEBUG -DQT_NO_DEBUG -arch arm64 -isysroot /nix/store/49rnbvkp4nywgr2pqcmii0dr4sbj9zs7-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -fPIC -Winvalid-pch -Xclang -include-pch -Xclang /nix/var/nix/builds/nix-10416-1035229145/source/build/CMakeFiles/ms_pch.dir/cmake_pch.hxx.pch -Xclang -include -Xclang /nix/var/nix/builds/nix-10416-1035229145/source/build/CMakeFiles/ms_pch.dir/cmake_pch.hxx -MD -MT importexport/CMakeFiles/importexport.dir/musicxml/exportxml.cpp.o -MF importexport/CMakeFiles/importexport.dir/musicxml/exportxml.cpp.o.d -o importexport/CMakeFiles/importexport.dir/musicxml/exportxml.cpp.o -c /nix/var/nix/builds/nix-10416-1035229145/source/importexport/musicxml/exportxml.cpp
/nix/var/nix/builds/nix-10416-1035229145/source/importexport/musicxml/exportxml.cpp:4616:38: error: no member named &#x27;gcd&#x27; in namespace &#x27;std&#x27;; did you mean simply &#x27;gcd&#x27;?
 4616 |             const int swingDivisor = std::gcd(text-&gt;swingParameters()-&gt;swingRatio, 100);
      |                                      ^~~~~~~~
      |                                      gcd
/nix/var/nix/builds/nix-10416-1035229145/source/importexport/musicxml/exportxml.cpp:1099:12: note: &#x27;gcd&#x27; declared here
 1099 | static int gcd(int a, int b)
      |            ^
1 error generated.
[785/839] Building CXX object importexport/CMakeFiles/importexport.dir/musicxml/importxml.cpp.o
[786/839] Building CXX object importexport/CMakeFiles/importexport.dir/musicxml/importxmlfirstpass.cpp.o
[787/839] Building CXX object importexport/CMakeFiles/importexport.dir/musicxml/musicxmlsupport.cpp.o
[788/839] Building CXX object importexport/CMakeFiles/importexport.dir/midiimport/importmidi_beat.cpp.o
[789/839] Building CXX object importexport/CMakeFiles/importexport.dir/midiimport/importmidi_chord.cpp.o
[790/839] Building CXX object importexport/CMakeFiles/importexport.dir/midiimport/importmidi_chordname.cpp.o
[791/839] Building CXX object importexport/CMakeFiles/importexport.dir/midiimport/importmidi_clef.cpp.o
[792/839] Building CXX object importexport/CMakeFiles/importexport.dir/midiimport/importmidi.cpp.o
[793/839] Building CXX object importexport/CMakeFiles/importexport.dir/musicxml/importmxmlpass1.cpp.o
[794/839] Building CXX object importexport/CMakeFiles/importexport.dir/musicxml/importmxmlpass2.cpp.o
ninja: build stopped: subcommand failed.</pre>
