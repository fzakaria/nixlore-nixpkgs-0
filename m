From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Thu, 23 Oct 2025 13:52:48 +0000
Message-ID: <437521.c3437155094@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#issuecomment-3437155094
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437521`
Commit: [`7fdf0e1fe64ee3e6c4a47a2198431a30b5f9fa9e`](https://github.com/NixOS/nixpkgs/commit/7fdf0e1fe64ee3e6c4a47a2198431a30b5f9fa9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fdf0e1fe64ee3e6c4a47a2198431a30b5f9fa9e..pull/437521/head))
Merge: [`b2c5bea168c20f7890f2757ea5f22a09dc47b192`](https://github.com/NixOS/nixpkgs/commit/b2c5bea168c20f7890f2757ea5f22a09dc47b192)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18750165433

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 16 packages failed to build:

- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.python-qt-qt6
- python313Packages.gepetto-gui

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt

---

Error logs: `x86_64-linux`

gepetto-viewer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/65pcx2hvpma1ca0jkiilpnj6cx8dnc4g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/la8rvvyaj5ygkc2h5inaw7jlfl8m0n60-gepetto-viewer-6.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/la8rvvyaj5ygkc2h5inaw7jlfl8m0n60-gepetto-viewer-6.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/la8rvvyaj5ygkc2h5inaw7jlfl8m0n60-gepetto-viewer-6.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/qwgs45s7672hsva5a881z88iz0d4n3h6-gepetto-viewer-6.0.0-doc/share/doc/gepetto-viewer -DCMAKE_INSTALL_INFODIR=/nix/store/6rlyv9svx2zkx9182rzfvbfd9w4rxig0-gepetto-viewer-6.0.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6rlyv9svx2zkx9182rzfvbfd9w4rxig0-gepetto-viewer-6.0.0-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9wky85qrg2ji61xq1fyqfy1jdsmixw8h-gepetto-viewer-6.0.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6rlyv9svx2zkx9182rzfvbfd9w4rxig0-gepetto-viewer-6.0.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6rlyv9svx2zkx9182rzfvbfd9w4rxig0-gepetto-viewer-6.0.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/la8rvvyaj5ygkc2h5inaw7jlfl8m0n60-gepetto-viewer-6.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/la8rvvyaj5ygkc2h5inaw7jlfl8m0n60-gepetto-viewer-6.0.0 -DBUILD_PY_QCUSTOM_PLOT:BOOL=TRUE -DBUILD_PY_QGV:BOOL=TRUE
-- JRL cmakemodules found on system at /nix/store/hx3jj62avhc45s8njqbij2ydy8xak52j-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules
CMake Error at /nix/store/hx3jj62avhc45s8njqbij2ydy8xak52j-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules/base.cmake:145 (message):
  JRL-CMakemodules require CMake &gt;= 3.22.  Please update your main
  &#x27;cmake_minimum_required&#x27;
Call Stack (most recent call first):
  CMakeLists.txt:59 (include)

-- Configuring incomplete, errors occurred!</pre>

kdePackages.python-qt
<pre>  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:1: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      | ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:13: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin_init.cpp:3:
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:4: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |    ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:16: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
make[1]: *** [Makefile:1347: com_trolltech_qt_core_builtin0.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [Makefile:1364: com_trolltech_qt_core_builtin_init.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:76: sub-src-make_first] Error 2</pre>

python312Packages.gepetto-viewer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/65pcx2hvpma1ca0jkiilpnj6cx8dnc4g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0j7z0q55ij6r6rpx6arsa61ci3hsv1z2-gepetto-viewer-6.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0j7z0q55ij6r6rpx6arsa61ci3hsv1z2-gepetto-viewer-6.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0j7z0q55ij6r6rpx6arsa61ci3hsv1z2-gepetto-viewer-6.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9rp8niwxr2yp8qdq2l148n9irmx2bswq-gepetto-viewer-6.0.0-doc/share/doc/gepetto-viewer -DCMAKE_INSTALL_INFODIR=/nix/store/a0ahaq7rz2bsrd73ypwa6yqbd1lhkhpb-gepetto-viewer-6.0.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/a0ahaq7rz2bsrd73ypwa6yqbd1lhkhpb-gepetto-viewer-6.0.0-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/06wk4i519bl6x7i0hd8iab9hdkjwy2s4-gepetto-viewer-6.0.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/a0ahaq7rz2bsrd73ypwa6yqbd1lhkhpb-gepetto-viewer-6.0.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/a0ahaq7rz2bsrd73ypwa6yqbd1lhkhpb-gepetto-viewer-6.0.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0j7z0q55ij6r6rpx6arsa61ci3hsv1z2-gepetto-viewer-6.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/0j7z0q55ij6r6rpx6arsa61ci3hsv1z2-gepetto-viewer-6.0.0 -DBUILD_PY_QCUSTOM_PLOT:BOOL=TRUE -DBUILD_PY_QGV:BOOL=TRUE
-- JRL cmakemodules found on system at /nix/store/hx3jj62avhc45s8njqbij2ydy8xak52j-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules
CMake Error at /nix/store/hx3jj62avhc45s8njqbij2ydy8xak52j-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules/base.cmake:145 (message):
  JRL-CMakemodules require CMake &gt;= 3.22.  Please update your main
  &#x27;cmake_minimum_required&#x27;
Call Stack (most recent call first):
  CMakeLists.txt:59 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 16 packages failed to build:

- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.python-qt-qt6
- python313Packages.gepetto-gui

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.python-qt

---

Error logs: `aarch64-linux`

gepetto-viewer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/65pcx2hvpma1ca0jkiilpnj6cx8dnc4g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bsbycrlr8iwi8sc5fz1dh8sp3ay2n8k9-gepetto-viewer-6.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bsbycrlr8iwi8sc5fz1dh8sp3ay2n8k9-gepetto-viewer-6.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bsbycrlr8iwi8sc5fz1dh8sp3ay2n8k9-gepetto-viewer-6.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/14vlwjxl5yvj6sjj8p1ipaazf4j7h5lr-gepetto-viewer-6.0.0-doc/share/doc/gepetto-viewer -DCMAKE_INSTALL_INFODIR=/nix/store/82g571pb33cv8yckv2k6s3gxlbs4fyni-gepetto-viewer-6.0.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/82g571pb33cv8yckv2k6s3gxlbs4fyni-gepetto-viewer-6.0.0-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dnaqjzld0ihyg6d2sr179dh58rfh9685-gepetto-viewer-6.0.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/82g571pb33cv8yckv2k6s3gxlbs4fyni-gepetto-viewer-6.0.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/82g571pb33cv8yckv2k6s3gxlbs4fyni-gepetto-viewer-6.0.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bsbycrlr8iwi8sc5fz1dh8sp3ay2n8k9-gepetto-viewer-6.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bsbycrlr8iwi8sc5fz1dh8sp3ay2n8k9-gepetto-viewer-6.0.0 -DBUILD_PY_QCUSTOM_PLOT:BOOL=TRUE -DBUILD_PY_QGV:BOOL=TRUE
-- JRL cmakemodules found on system at /nix/store/0s1drj3knyh68jv91gcbkrmh0ljkaxkp-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules
CMake Error at /nix/store/0s1drj3knyh68jv91gcbkrmh0ljkaxkp-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules/base.cmake:145 (message):
  JRL-CMakemodules require CMake &gt;= 3.22.  Please update your main
  &#x27;cmake_minimum_required&#x27;
Call Stack (most recent call first):
  CMakeLists.txt:59 (include)

-- Configuring incomplete, errors occurred!</pre>

kdePackages.python-qt
<pre>  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:1: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      | ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:13: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:1347: com_trolltech_qt_core_builtin0.o] Error 1
make[1]: *** Waiting for unfinished jobs....
In file included from ../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin_init.cpp:3:
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:4: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |    ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:16: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
make[1]: *** [Makefile:1364: com_trolltech_qt_core_builtin_init.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:76: sub-src-make_first] Error 2</pre>

python312Packages.gepetto-viewer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/65pcx2hvpma1ca0jkiilpnj6cx8dnc4g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/n8a4q2gh3q5cnbcq95293k1v3klaxgh7-gepetto-viewer-6.0.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/n8a4q2gh3q5cnbcq95293k1v3klaxgh7-gepetto-viewer-6.0.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/n8a4q2gh3q5cnbcq95293k1v3klaxgh7-gepetto-viewer-6.0.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/cbsqin4mzvv8n0djqn69k79gadxjggka-gepetto-viewer-6.0.0-doc/share/doc/gepetto-viewer -DCMAKE_INSTALL_INFODIR=/nix/store/ipw9rr7il6bgwcnaj9jagvs8w97z5lv7-gepetto-viewer-6.0.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ipw9rr7il6bgwcnaj9jagvs8w97z5lv7-gepetto-viewer-6.0.0-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xgjjl4kacb9hjglzbg0277nr5s0xkfyf-gepetto-viewer-6.0.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ipw9rr7il6bgwcnaj9jagvs8w97z5lv7-gepetto-viewer-6.0.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ipw9rr7il6bgwcnaj9jagvs8w97z5lv7-gepetto-viewer-6.0.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/n8a4q2gh3q5cnbcq95293k1v3klaxgh7-gepetto-viewer-6.0.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/n8a4q2gh3q5cnbcq95293k1v3klaxgh7-gepetto-viewer-6.0.0 -DBUILD_PY_QCUSTOM_PLOT:BOOL=TRUE -DBUILD_PY_QGV:BOOL=TRUE
-- JRL cmakemodules found on system at /nix/store/0s1drj3knyh68jv91gcbkrmh0ljkaxkp-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules
CMake Error at /nix/store/0s1drj3knyh68jv91gcbkrmh0ljkaxkp-jrl-cmakemodules-1.1.0/share/jrl-cmakemodules/base.cmake:145 (message):
  JRL-CMakemodules require CMake &gt;= 3.22.  Please update your main
  &#x27;cmake_minimum_required&#x27;
Call Stack (most recent call first):
  CMakeLists.txt:59 (include)

-- Configuring incomplete, errors occurred!</pre>

python312Packages.python-qt-qt6
<pre>  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:1: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      | ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.cpp:508:13: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  508 | QByteArray  PythonQtWrapper_QByteArray::operator std :: string_view(QByteArray* theWrappedObject) const
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin_init.cpp:3:
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:4: error: return type specified for &#x27;operator std::string_view {aka std::basic_string_view&lt;char&gt;}&#x27;
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |    ^~~~~~~~~~
../generated_cpp/com_trolltech_qt_core_builtin/com_trolltech_qt_core_builtin0.h:154:16: error: &#x27;PythonQtWrapper_QByteArray::operator std::string_view(QByteArray*) const&#x27; must have no arguments
  154 |    QByteArray  operator std :: string_view(QByteArray* theWrappedObject) const;
      |                ^~~~~~~~
make[1]: *** [Makefile:1347: com_trolltech_qt_core_builtin0.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [Makefile:1364: com_trolltech_qt_core_builtin_init.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:76: sub-src-make_first] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.python-qt
- python313Packages.gepetto-gui

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.python-qt
- python313Packages.gepetto-gui
