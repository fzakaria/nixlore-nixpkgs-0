From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brewtarget: 4.2.1 -> 5.0.4
Date: Tue, 03 Feb 2026 12:53:45 +0000
Message-ID: <476845.c3841142153@nixpkgs.nixlore.dev>
In-Reply-To: <476845@nixpkgs.nixlore.dev>
References: <476845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476845#issuecomment-3841142153
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476845`
Commit: [`292e1893754df8e04b9100dfed62a9ddd4b3417e`](https://github.com/NixOS/nixpkgs/commit/292e1893754df8e04b9100dfed62a9ddd4b3417e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/292e1893754df8e04b9100dfed62a9ddd4b3417e..pull/476845/head))
Merge: [`0db62de36dfb6d9921adbaad670b297f151a0bf3`](https://github.com/NixOS/nixpkgs/commit/0db62de36dfb6d9921adbaad670b297f151a0bf3)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21630073501

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brewtarget

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brewtarget

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- brewtarget

---

Error logs: `x86_64-darwin`

brewtarget
<pre>1 error generated.
[261/728] Compiling C++ object libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o
FAILED: [code=1] libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o
clang++ -Ilibcommon_code.a.p -I. -I.. -I../src -I../third-party/valijson/include -I../third-party/libbacktrace -I/nix/store/ffjwla9h6yd9qzsq2xv2syx84mz1cl6w-xerces-c-3.3.0/include -I/nix/store/v6a6id2nqpi2ixy0aj0krc4pgh6dh1gi-xalan-c-1.12.0/include -I/nix/store/9x24bz4hbbdg95g6bjylg0c4nk5l015k-boost-1.87.0-dev/include -I/nix/store/cxbi8i797yv0h7mn75mmwsfzshddnipz-openssl-3.6.0-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++23 -D_GNU_SOURCE -DBOOST_ALL_NO_LIB -DQT_XML_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtXml.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtXml.framework -DQT_SVG_LIB -isystem/nix/store/mc1vd2pjk22d003nc3bgryhshrgjj7h4-qtsvg-6.10.1/lib/QtSvg.framework/Headers -isystem/nix/store/mc1vd2pjk22d003nc3bgryhshrgjj7h4-qtsvg-6.10.1/lib/QtSvg.framework -DQT_SQL_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtSql.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtSql.framework -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtPrintSupport.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtPrintSupport.framework -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtNetwork.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtNetwork.framework -isystem/nix/store/9y6s29crlpw4n17wnl4yjiiiv6a3qb0a-qtmultimedia-6.10.1/lib/QtMultimedia.framework/Headers -isystem/nix/store/9y6s29crlpw4n17wnl4yjiiiv6a3qb0a-qtmultimedia-6.10.1/lib/QtMultimedia.framework -DQT_GUI_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtGui.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtGui.framework -DQT_CORE_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtCore.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtCore.framework -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/mkspecs/macx-clang -MD -MQ libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o -MF libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o.d -o libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o -c libcommon_code.a.p/moc_AboutDialog.cpp
In file included from libcommon_code.a.p/moc_AboutDialog.cpp:9:
In file included from libcommon_code.a.p/../../src/AboutDialog.h:23:
In file included from /nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework/Headers/QDialog:1:
/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework/Headers/qdialog.h:8:10: fatal error: &#x27;QtWidgets/qtwidgetsglobal.h&#x27; file not found
    8 | #include &lt;QtWidgets/qtwidgetsglobal.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[262/728] Compiling C++ object libcommon_code.a.p/meson-generated_moc_AncestorDialog.cpp.o
FAILED: [code=1] libcommon_code.a.p/meson-generated_moc_AncestorDialog.cpp.o
clang++ -Ilibcommon_code.a.p -I. -I.. -I../src -I../third-party/valijson/include -I../third-party/libbacktrace -I/nix/store/ffjwla9h6yd9qzsq2xv2syx84mz1cl6w-xerces-c-3.3.0/include -I/nix/store/v6a6id2nqpi2ixy0aj0krc4pgh6dh1gi-xalan-c-1.12.0/include -I/nix/store/9x24bz4hbbdg95g6bjylg0c4nk5l015k-boost-1.87.0-dev/include -I/nix/store/cxbi8i797yv0h7mn75mmwsfzshddnipz-openssl-3.6.0-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++23 -D_GNU_SOURCE -DBOOST_ALL_NO_LIB -DQT_XML_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtXml.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtXml.framework -DQT_SVG_LIB -isystem/nix/store/mc1vd2pjk22d003nc3bgryhshrgjj7h4-qtsvg-6.10.1/lib/QtSvg.framework/Headers -isystem/nix/store/mc1vd2pjk22d003nc3bgryhshrgjj7h4-qtsvg-6.10.1/lib/QtSvg.framework -DQT_SQL_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtSql.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtSql.framework -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtPrintSupport.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtPrintSupport.framework -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtWidgets.framework -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtNetwork.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtNetwork.framework -isystem/nix/store/9y6s29crlpw4n17wnl4yjiiiv6a3qb0a-qtmultimedia-6.10.1/lib/QtMultimedia.framework/Headers -isystem/nix/store/9y6s29crlpw4n17wnl4yjiiiv6a3qb0a-qtmultimedia-6.10.1/lib/QtMultimedia.framework -DQT_GUI_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtGui.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtGui.framework -DQT_CORE_LIB -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtCore.framework/Headers -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/lib/QtCore.framework -isystem/nix/store/ny7303xzdr59s9s4rw5af84b9bp5k7r8-qtbase-6.10.1/mkspecs/macx-clang -MD -MQ libcommon_code.a.p/meson-generated_moc_AncestorDialog.cpp.o -MF libcommon_code.a.p/meson-generated_moc_AncestorDialog.cpp.o.d -o libcommon_code.a.p/meson-generated_moc_AncestorDialog.cpp.o -c libcommon_code.a.p/moc_AncestorDialog.cpp
In file included from libcommon_code.a.p/moc_AncestorDialog.cpp:9:
libcommon_code.a.p/../../src/AncestorDialog.h:21:10: fatal error: &#x27;QtCore/QVariant&#x27; file not found
   21 | #include &lt;QtCore/QVariant&gt;
      |          ^~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- brewtarget

---

Error logs: `aarch64-darwin`

brewtarget
<pre>clang++ -Ilibcommon_code.a.p -I. -I.. -I../src -I../third-party/valijson/include -I../third-party/libbacktrace -I/nix/store/5ixkiwxbfdn36zrx0xqfnyma73kmdgbr-xerces-c-3.3.0/include -I/nix/store/m0aavxvx4hbcrgq4jkckhiw36mg5hrwz-xalan-c-1.12.0/include -I/nix/store/0989pkymnf7b0g4gdyk55c35dn2czgwl-boost-1.87.0-dev/include -I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++23 -D_GNU_SOURCE -DBOOST_ALL_NO_LIB -DQT_XML_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtXml.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtXml.framework -DQT_SVG_LIB -isystem/nix/store/dx98f4b2dj53plvcr9in3y6ganf5mwxz-qtsvg-6.10.1/lib/QtSvg.framework/Headers -isystem/nix/store/dx98f4b2dj53plvcr9in3y6ganf5mwxz-qtsvg-6.10.1/lib/QtSvg.framework -DQT_SQL_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtSql.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtSql.framework -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtPrintSupport.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtPrintSupport.framework -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtNetwork.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtNetwork.framework -isystem/nix/store/64q2k8bwpb15mwarrwbjpwv2pq9dl1sj-qtmultimedia-6.10.1/lib/QtMultimedia.framework/Headers -isystem/nix/store/64q2k8bwpb15mwarrwbjpwv2pq9dl1sj-qtmultimedia-6.10.1/lib/QtMultimedia.framework -DQT_GUI_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtGui.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtGui.framework -DQT_CORE_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtCore.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtCore.framework -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/mkspecs/macx-clang -MD -MQ libcommon_code.a.p/meson-generated_moc_AlcoholTool.cpp.o -MF libcommon_code.a.p/meson-generated_moc_AlcoholTool.cpp.o.d -o libcommon_code.a.p/meson-generated_moc_AlcoholTool.cpp.o -c libcommon_code.a.p/moc_AlcoholTool.cpp
In file included from libcommon_code.a.p/moc_AlcoholTool.cpp:9:
In file included from libcommon_code.a.p/../../src/AlcoholTool.h:23:
In file included from /nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers/QDialog:1:
/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers/qdialog.h:8:10: fatal error: &#x27;QtWidgets/qtwidgetsglobal.h&#x27; file not found
    8 | #include &lt;QtWidgets/qtwidgetsglobal.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[260/728] Compiling Qt resources qt6-resources_qrc
[261/728] Compiling C++ object libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o
FAILED: [code=1] libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o
clang++ -Ilibcommon_code.a.p -I. -I.. -I../src -I../third-party/valijson/include -I../third-party/libbacktrace -I/nix/store/5ixkiwxbfdn36zrx0xqfnyma73kmdgbr-xerces-c-3.3.0/include -I/nix/store/m0aavxvx4hbcrgq4jkckhiw36mg5hrwz-xalan-c-1.12.0/include -I/nix/store/0989pkymnf7b0g4gdyk55c35dn2czgwl-boost-1.87.0-dev/include -I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++23 -D_GNU_SOURCE -DBOOST_ALL_NO_LIB -DQT_XML_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtXml.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtXml.framework -DQT_SVG_LIB -isystem/nix/store/dx98f4b2dj53plvcr9in3y6ganf5mwxz-qtsvg-6.10.1/lib/QtSvg.framework/Headers -isystem/nix/store/dx98f4b2dj53plvcr9in3y6ganf5mwxz-qtsvg-6.10.1/lib/QtSvg.framework -DQT_SQL_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtSql.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtSql.framework -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtPrintSupport.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtPrintSupport.framework -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtNetwork.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtNetwork.framework -isystem/nix/store/64q2k8bwpb15mwarrwbjpwv2pq9dl1sj-qtmultimedia-6.10.1/lib/QtMultimedia.framework/Headers -isystem/nix/store/64q2k8bwpb15mwarrwbjpwv2pq9dl1sj-qtmultimedia-6.10.1/lib/QtMultimedia.framework -DQT_GUI_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtGui.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtGui.framework -DQT_CORE_LIB -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtCore.framework/Headers -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtCore.framework -isystem/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/mkspecs/macx-clang -MD -MQ libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o -MF libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o.d -o libcommon_code.a.p/meson-generated_moc_AboutDialog.cpp.o -c libcommon_code.a.p/moc_AboutDialog.cpp
In file included from libcommon_code.a.p/moc_AboutDialog.cpp:9:
In file included from libcommon_code.a.p/../../src/AboutDialog.h:23:
In file included from /nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers/QDialog:1:
/nix/store/rfivsbp38991fmk9n0gds78lan3zwa4j-qtbase-6.10.1/lib/QtWidgets.framework/Headers/qdialog.h:8:10: fatal error: &#x27;QtWidgets/qtwidgetsglobal.h&#x27; file not found
    8 | #include &lt;QtWidgets/qtwidgetsglobal.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.</pre>
