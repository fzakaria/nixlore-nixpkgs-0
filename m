From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Wed, 31 Dec 2025 15:04:43 +0000
Message-ID: <474910.c3702356341@nixpkgs.nixlore.dev>
In-Reply-To: <474910@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#issuecomment-3702356341
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474910`
Commit: [`313bebc402d5763d7826a6a0c8087d1c8f8b0321`](https://github.com/NixOS/nixpkgs/commit/313bebc402d5763d7826a6a0c8087d1c8f8b0321) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/313bebc402d5763d7826a6a0c8087d1c8f8b0321..pull/474910/head))
Merge: [`b5d026b5b3c59e9e81b2d8923859728ebad6478d`](https://github.com/NixOS/nixpkgs/commit/b5d026b5b3c59e9e81b2d8923859728ebad6478d)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/20621323540

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- alice-tools-qt5
- alice-tools-qt6

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- alice-tools-qt5
- alice-tools-qt6

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- alice-tools-qt6

  :white_check_mark: 1 package built:

- alice-tools-qt5

---

Error logs: `x86_64-darwin`

alice-tools-qt6
<pre>FAILED: [code=1] src/galice.p/meson-generated_moc_ex_table_model.cpp.o
clang++ -Isrc/galice.p -Isrc -I../src -I../include -I../subprojects/libsys4/include -I/nix/store/00xgrzf29vdnr4yf63pfvklj4bhmbzd5-zlib-1.3.1-dev/include -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/mkspecs/macx-clang -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/include -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtGui.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtGui.framework -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtWidgets.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtWidgets.framework -fdiagnostics-color=always -Wall -Winvalid-pch -std=c++17 -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -MD -MQ src/galice.p/meson-generated_moc_ex_table_model.cpp.o -MF src/galice.p/meson-generated_moc_ex_table_model.cpp.o.d -o src/galice.p/meson-generated_moc_ex_table_model.cpp.o -c src/galice.p/moc_ex_table_model.cpp
In file included from src/galice.p/moc_ex_table_model.cpp:9:
In file included from src/galice.p/../../../src/gui/ex_table_model.hpp:20:
In file included from /nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers/QAbstractTableModel:1:
/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers/qabstractitemmodel.h:9:10: fatal error: &#x27;QtCore/qcompare.h&#x27; file not found
    9 | #include &lt;QtCore/qcompare.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
[137/167] Compiling C++ object src/galice.p/meson-generated_moc_acx_model.cpp.o
FAILED: [code=1] src/galice.p/meson-generated_moc_acx_model.cpp.o
clang++ -Isrc/galice.p -Isrc -I../src -I../include -I../subprojects/libsys4/include -I/nix/store/00xgrzf29vdnr4yf63pfvklj4bhmbzd5-zlib-1.3.1-dev/include -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/mkspecs/macx-clang -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/include -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtGui.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtGui.framework -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtWidgets.framework/Headers -I/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtWidgets.framework -fdiagnostics-color=always -Wall -Winvalid-pch -std=c++17 -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -MD -MQ src/galice.p/meson-generated_moc_acx_model.cpp.o -MF src/galice.p/meson-generated_moc_acx_model.cpp.o.d -o src/galice.p/meson-generated_moc_acx_model.cpp.o -c src/galice.p/moc_acx_model.cpp
In file included from src/galice.p/moc_acx_model.cpp:9:
In file included from src/galice.p/../../../src/gui/acx_model.hpp:21:
In file included from /nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers/QAbstractTableModel:1:
/nix/store/j74a54avjwcsfp0kgzfv9cx4y8lkvr09-qtbase-6.10.1/lib/QtCore.framework/Headers/qabstractitemmodel.h:9:10: fatal error: &#x27;QtCore/qcompare.h&#x27; file not found
    9 | #include &lt;QtCore/qcompare.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- alice-tools-qt6

  :white_check_mark: 1 package built:

- alice-tools-qt5

---

Error logs: `aarch64-darwin`

alice-tools-qt6
<pre>FAILED: [code=1] src/galice.p/meson-generated_moc_ex_table_model.cpp.o
clang++ -Isrc/galice.p -Isrc -I../src -I../include -I../subprojects/libsys4/include -I/nix/store/2r0ifznmck9zchmh5n3615ib5ksb95vq-zlib-1.3.1-dev/include -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/mkspecs/macx-clang -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/include -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtGui.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtGui.framework -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtWidgets.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtWidgets.framework -fdiagnostics-color=always -Wall -Winvalid-pch -std=c++17 -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -MD -MQ src/galice.p/meson-generated_moc_ex_table_model.cpp.o -MF src/galice.p/meson-generated_moc_ex_table_model.cpp.o.d -o src/galice.p/meson-generated_moc_ex_table_model.cpp.o -c src/galice.p/moc_ex_table_model.cpp
In file included from src/galice.p/moc_ex_table_model.cpp:9:
In file included from src/galice.p/../../../src/gui/ex_table_model.hpp:20:
In file included from /nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers/QAbstractTableModel:1:
/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers/qabstractitemmodel.h:9:10: fatal error: &#x27;QtCore/qcompare.h&#x27; file not found
    9 | #include &lt;QtCore/qcompare.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
[137/167] Compiling C++ object src/galice.p/meson-generated_moc_acx_model.cpp.o
FAILED: [code=1] src/galice.p/meson-generated_moc_acx_model.cpp.o
clang++ -Isrc/galice.p -Isrc -I../src -I../include -I../subprojects/libsys4/include -I/nix/store/2r0ifznmck9zchmh5n3615ib5ksb95vq-zlib-1.3.1-dev/include -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/mkspecs/macx-clang -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/include -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtGui.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtGui.framework -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtWidgets.framework/Headers -I/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtWidgets.framework -fdiagnostics-color=always -Wall -Winvalid-pch -std=c++17 -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -MD -MQ src/galice.p/meson-generated_moc_acx_model.cpp.o -MF src/galice.p/meson-generated_moc_acx_model.cpp.o.d -o src/galice.p/meson-generated_moc_acx_model.cpp.o -c src/galice.p/moc_acx_model.cpp
In file included from src/galice.p/moc_acx_model.cpp:9:
In file included from src/galice.p/../../../src/gui/acx_model.hpp:21:
In file included from /nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers/QAbstractTableModel:1:
/nix/store/24mq8xxzj9a864j2449l8jh74l70ylyc-qtbase-6.10.1/lib/QtCore.framework/Headers/qabstractitemmodel.h:9:10: fatal error: &#x27;QtCore/qcompare.h&#x27; file not found
    9 | #include &lt;QtCore/qcompare.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.</pre>
