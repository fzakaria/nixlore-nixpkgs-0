From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sat, 17 Jan 2026 08:21:55 +0000
Message-ID: <478650.c3762896135@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3762896135
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478650`
Commit: `795775b825c59a70cb408eb34fed4467dde5e08e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- musescore-evolution

---

Error logs: `aarch64-darwin`

musescore-evolution
<pre>[98/839] Building CXX object importexport/rtf2html/CMakeFiles/rtf2html.dir/rtf_keyword.cpp.o
[99/839] Building CXX object telemetry/CMakeFiles/telemetry.dir/telemetry_autogen/mocs_compilation.cpp.o
[100/839] Building CXX object importexport/rtf2html/CMakeFiles/rtf2html.dir/fmt_opts.cpp.o
[101/839] Building CXX object telemetry/CMakeFiles/telemetry.dir/actioneventobserver.cpp.o
[102/839] Building CXX object mscore/CMakeFiles/cocoabridge.dir/cocoabridge_autogen/mocs_compilation.cpp.o
[103/839] Building CXX object mscore/CMakeFiles/cocoabridge.dir/macos/cocoabridge.mm.o
FAILED: [code=1] mscore/CMakeFiles/cocoabridge.dir/macos/cocoabridge.mm.o
/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang++ -DMUSESCORE_REVISION=\&quot;\&quot; -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_GUI_LIB -DQT_HELP_LIB -DQT_NETWORK_LIB -DQT_OPENGL_LIB -DQT_PRINTSUPPORT_LIB -DQT_QMLMODELS_LIB -DQT_QML_LIB -DQT_QUICKCONTROLS2_LIB -DQT_QUICKTEMPLATES2_LIB -DQT_QUICKWIDGETS_LIB -DQT_QUICK_LIB -DQT_SQL_LIB -DQT_SVG_LIB -DQT_TESTLIB_LIB -DQT_WIDGETS_LIB -DQT_XMLPATTERNS_LIB -DQT_XML_LIB -DTELEMETRY_DISABLED -DZITA_REVERB -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build/mscore -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build/mscore/cocoabridge_autogen/include -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtCore -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/./mkspecs/macx-clang -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtGui -I/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtTest -I/nix/store/gfa8h1ikcagb48i0pa9g1fcqfvzqgmvi-qtdeclarative-5.15.18-dev/include/QtQml -I/nix/store/gfa8h1ikcagb48i0pa9g1fcqfvzqgmvi-qtdeclarative-5.15.18-dev/include/QtQuick -I/nix/store/gfa8h1ikcagb48i0pa9g1fcqfvzqgmvi-qtdeclarative-5.15.18-dev/include/QtQmlModels -I/nix/store/kzwq171lhvhcvf4nmisv3l4qb9qyiiw2-qtquickcontrols2-5.15.18-dev/include/QtQuickControls2 -I/nix/store/gfa8h1ikcagb48i0pa9g1fcqfvzqgmvi-qtdeclarative-5.15.18-dev/include/QtQuickWidgets -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtXml -I/nix/store/zlqsg58j1971vakblqj4vqprb10r7487-qtxmlpatterns-5.15.18-dev/include/QtXmlPatterns -I/nix/store/ignhpwgbvfzq0p013xzqczxxcpxnv3bq-qtsvg-5.15.18-dev/include/QtSvg -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtSql -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtPrintSupport -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtConcurrent -I/nix/store/m4imcvz0nlr0k9bmql349haxr7jbz6h1-qtbase-5.15.18-dev/include/QtOpenGL -I/nix/store/jwcpvlgxrc1an4vk537v4w5mzd68sqhd-qttools-5.15.18-dev/include/QtHelp -I/nix/store/kzwq171lhvhcvf4nmisv3l4qb9qyiiw2-qtquickcontrols2-5.15.18-dev/include/QtQuickTemplates2 -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/thirdparty -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/global -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/importexport -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/singleapp/src -I/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/telemetry -std=gnu++11 -fPIC -stdlib=libc++ -Wno-inconsistent-missing-override -Wno-deprecated-register -O2 -DNDEBUG -DQT_NO_DEBUG -arch arm64 -isysroot /nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=10.13 -Winvalid-pch -Xclang -include-pch -Xclang /nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build/CMakeFiles/ms_pch.dir/cmake_pch.hxx.pch -Xclang -include -Xclang /nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build/CMakeFiles/ms_pch.dir/cmake_pch.hxx -MD -MT mscore/CMakeFiles/cocoabridge.dir/macos/cocoabridge.mm.o -MF mscore/CMakeFiles/cocoabridge.dir/macos/cocoabridge.mm.o.d -o mscore/CMakeFiles/cocoabridge.dir/macos/cocoabridge.mm.o -c /nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore/macos/cocoabridge.mm
error: Objective-C was disabled in precompiled file &#x27;/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/build/CMakeFiles/ms_pch.dir/cmake_pch.hxx.pch&#x27; but is currently enabled
1 error generated.
[104/839] Building CXX object telemetry/CMakeFiles/telemetry.dir/telemetrysetup.cpp.o
[105/839] Building CXX object audiofile/CMakeFiles/audiofile.dir/audiofile_autogen/mocs_compilation.cpp.o
[106/839] Building CXX object importexport/rtf2html/CMakeFiles/rtf2html.dir/rtf_table.cpp.o
[107/839] Building CXX object audiofile/CMakeFiles/audiofile.dir/audiofile.cpp.o
[108/839] Building CXX object awl/CMakeFiles/awl.dir/aslider.cpp.o
[109/839] Building CXX object awl/CMakeFiles/awl.dir/knob.cpp.o
[110/839] Building CXX object telemetry/CMakeFiles/telemetry.dir/widgets/telemetrypermissiondialog.cpp.o
[111/839] Building CXX object importexport/rtf2html/CMakeFiles/rtf2html.dir/rtf2html.cpp.o
[112/839] Building CXX object awl/CMakeFiles/awl.dir/awl_autogen/mocs_compilation.cpp.o
ninja: build stopped: subcommand failed.</pre>
