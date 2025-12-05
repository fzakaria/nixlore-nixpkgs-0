From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caesium-image-compressor: init at 2.8.5
Date: Fri, 05 Dec 2025 07:15:54 +0000
Message-ID: <429347.c3615593178@nixpkgs.nixlore.dev>
In-Reply-To: <429347@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347#issuecomment-3615593178
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429347`
Commit: [`8eabcf2a17d3726ec1fc3c196026345fdb1d85ec`](https://github.com/NixOS/nixpkgs/commit/8eabcf2a17d3726ec1fc3c196026345fdb1d85ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8eabcf2a17d3726ec1fc3c196026345fdb1d85ec..pull/429347/head))
Merge: [`d5394fd575b407645fad1b495e68386904e15909`](https://github.com/NixOS/nixpkgs/commit/d5394fd575b407645fad1b495e68386904e15909)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/19955233296

---
### `x86_64-linux`

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `x86_64-linux`

caesium-image-compressor
<pre>  125 |     QElapsedTimer compressionTimer;
      |     ^~~~~~~~~~~~~
      |     QBasicTimer
cc1plus: note: unrecognized command-line option &#x27;-Wno-deprecated-register&#x27; may have been intended to silence earlier diagnostics
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1598: CMakeFiles/caesium_image_compressor.dir/caesium_image_compressor_autogen/mocs_compilation.cpp.o] Error 1
/build/source/src/MainWindow.cpp: In member function &#x27;void MainWindow::startCompression(bool)&#x27;:
/build/source/src/MainWindow.cpp:671:5: error: &#x27;compressionTimer&#x27; was not declared in this scope; did you mean &#x27;compressionWatcher&#x27;?
  671 |     compressionTimer.start();
      |     ^~~~~~~~~~~~~~~~
      |     compressionWatcher
/build/source/src/MainWindow.cpp: In member function &#x27;void MainWindow::compressionFinished()&#x27;:
/build/source/src/MainWindow.cpp:815:38: error: &#x27;compressionTimer&#x27; was not declared in this scope; did you mean &#x27;compressionWatcher&#x27;?
  815 |     compressionSummary.elapsedTime = compressionTimer.isValid() ? compressionTimer.elapsed() : 0;
      |                                      ^~~~~~~~~~~~~~~~
      |                                      compressionWatcher
At global scope:
cc1plus: note: unrecognized command-line option &#x27;-Wno-deprecated-register&#x27; may have been intended to silence earlier diagnostics
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1626: CMakeFiles/caesium_image_compressor.dir/src/MainWindow.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:114: CMakeFiles/caesium_image_compressor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `aarch64-linux`

caesium-image-compressor
<pre>make[2]: *** Waiting for unfinished jobs....
At global scope:
cc1plus: note: unrecognized command-line option &#x27;-Wno-deprecated-register&#x27; may have been intended to silence earlier diagnostics
cc1plus: note: unrecognized command-line option &#x27;-Wno-deprecated-register&#x27; may have been intended to silence earlier diagnostics
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1598: CMakeFiles/caesium_image_compressor.dir/caesium_image_compressor_autogen/mocs_compilation.cpp.o] Error 1
/build/source/src/MainWindow.cpp: In member function &#x27;void MainWindow::startCompression(bool)&#x27;:
/build/source/src/MainWindow.cpp:671:5: error: &#x27;compressionTimer&#x27; was not declared in this scope; did you mean &#x27;compressionWatcher&#x27;?
  671 |     compressionTimer.start();
      |     ^~~~~~~~~~~~~~~~
      |     compressionWatcher
/build/source/src/MainWindow.cpp: In member function &#x27;void MainWindow::compressionFinished()&#x27;:
/build/source/src/MainWindow.cpp:815:38: error: &#x27;compressionTimer&#x27; was not declared in this scope; did you mean &#x27;compressionWatcher&#x27;?
  815 |     compressionSummary.elapsedTime = compressionTimer.isValid() ? compressionTimer.elapsed() : 0;
      |                                      ^~~~~~~~~~~~~~~~
      |                                      compressionWatcher
At global scope:
cc1plus: note: unrecognized command-line option &#x27;-Wno-deprecated-register&#x27; may have been intended to silence earlier diagnostics
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1626: CMakeFiles/caesium_image_compressor.dir/src/MainWindow.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:114: CMakeFiles/caesium_image_compressor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `x86_64-darwin`

caesium-image-compressor
<pre>      |                                    ^                              ~~~~~~~~~~~~~~~~~~
/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:212:36: note: candidate function not viable: no known conversion from &#x27;void (QComboBox::*)(int)&#x27; to &#x27;const QMetaMethod&#x27; for 2nd argument
  212 |     static QMetaObject::Connection connect(const QObject *sender, const QMetaMethod &amp;signal,
      |                                    ^                              ~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:408:41: note: candidate function not viable: no known conversion from &#x27;MainWindow&#x27; to &#x27;const QObject&#x27; for object argument
  408 | inline QMetaObject::Connection QObject::connect(const QObject *asender, const char *asignal,
      |                                         ^
/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:230:9: note: candidate template ignored: substitution failure [with Func1 = void (QComboBox::*)(int), Func2 = void (MainWindow::*)(int) const]: no type named &#x27;ContextType&#x27; in &#x27;QtPrivate::ContextTypeForFunctor&lt;void (MainWindow::*)(int) const&gt;&#x27;
  230 |         connect(const typename QtPrivate::FunctionPointer&lt;Func1&gt;::Object *sender, Func1 signal,
      |         ^
  231 |                 const typename QtPrivate::ContextTypeForFunctor&lt;Func2&gt;::ContextType *context, Func2 &amp;&amp;slot,
      |                                                                         ~~~~~~~~~~~
/nix/store/f3llnzcw5j6mhx3iq23y1z3b1siwd0rs-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:279:9: note: candidate function template not viable: requires 3 arguments, but 4 were provided
  279 |         connect(const typename QtPrivate::FunctionPointer&lt;Func1&gt;::Object *sender, Func1 signal, Func2 &amp;&amp;slot)
      |         ^       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1644: CMakeFiles/caesium_image_compressor.dir/src/MainWindow.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:114: CMakeFiles/caesium_image_compressor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caesium-image-compressor

  :white_check_mark: 1 package built:

- libcaesium

---

Error logs: `aarch64-darwin`

caesium-image-compressor
<pre>      |                                    ^                              ~~~~~~~~~~~~~~~~~~
/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:212:36: note: candidate function not viable: no known conversion from &#x27;void (QComboBox::*)(int)&#x27; to &#x27;const QMetaMethod&#x27; for 2nd argument
  212 |     static QMetaObject::Connection connect(const QObject *sender, const QMetaMethod &amp;signal,
      |                                    ^                              ~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:408:41: note: candidate function not viable: no known conversion from &#x27;MainWindow&#x27; to &#x27;const QObject&#x27; for object argument
  408 | inline QMetaObject::Connection QObject::connect(const QObject *asender, const char *asignal,
      |                                         ^
/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:230:9: note: candidate template ignored: substitution failure [with Func1 = void (QComboBox::*)(int), Func2 = void (MainWindow::*)(int) const]: no type named &#x27;ContextType&#x27; in &#x27;QtPrivate::ContextTypeForFunctor&lt;void (MainWindow::*)(int) const&gt;&#x27;
  230 |         connect(const typename QtPrivate::FunctionPointer&lt;Func1&gt;::Object *sender, Func1 signal,
      |         ^
  231 |                 const typename QtPrivate::ContextTypeForFunctor&lt;Func2&gt;::ContextType *context, Func2 &amp;&amp;slot,
      |                                                                         ~~~~~~~~~~~
/nix/store/s3y5vpdhz5mk313jpsbl8nq7vgfr2yip-qtbase-6.10.1/lib/QtCore.framework/Headers/qobject.h:279:9: note: candidate function template not viable: requires 3 arguments, but 4 were provided
  279 |         connect(const typename QtPrivate::FunctionPointer&lt;Func1&gt;::Object *sender, Func1 signal, Func2 &amp;&amp;slot)
      |         ^       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/caesium_image_compressor.dir/build.make:1644: CMakeFiles/caesium_image_compressor.dir/src/MainWindow.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:114: CMakeFiles/caesium_image_compressor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
