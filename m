From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: disable vulnerable Qt5 webengine by default, add Qt6 support, clean, adopt
Date: Tue, 13 Jan 2026 14:35:47 +0000
Message-ID: <437521.c3744686456@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521#issuecomment-3744686456
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437521`
Commit: [`e7e2d1745cb9ac339b3de67f2b28787297fbef29`](https://github.com/NixOS/nixpkgs/commit/e7e2d1745cb9ac339b3de67f2b28787297fbef29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7e2d1745cb9ac339b3de67f2b28787297fbef29..pull/437521/head))
Merge: [`e87f1ad973fd984aed24dcf4e8cc13cf583c1915`](https://github.com/NixOS/nixpkgs/commit/e87f1ad973fd984aed24dcf4e8cc13cf583c1915)

Logs: https://github.com/nim65s/nixpkgs-review-gha/actions/runs/20959054595

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 4 packages built:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python314Packages.python-qt
- python314Packages.python-qt-qt6

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :white_check_mark: 4 packages built:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python314Packages.python-qt
- python314Packages.python-qt-qt6

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python314Packages.python-qt-qt6

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python314Packages.python-qt

---

Error logs: `x86_64-darwin`

kdePackages.python-qt
<pre>ld: warning: dylib (/nix/store/nmyqs1v31s1274ry57q4l31sq64qdqy1-qtdeclarative-6.10.1/lib/QtQml.framework/QtQml) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/9fppq8gfy7j8g7k62my3zdpgiwxr705p-qtpositioning-6.10.1/lib/QtPositioning.framework/QtPositioning) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/p4lhvmp0qc7pwd4ngq033m1kshhqgxwy-cups-2.4.16-lib/lib/libcups.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/sbp7sp9a43cvdlc98h0997flifb9gfn7-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.0)
Undefined symbols for architecture x86_64:
  &quot;PythonQt_init_QtQml(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtSvg(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtQuick(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtUiTools(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:460: ../../lib/libPythonQt_QtAll-Qt6-Python3.13.3.2.0.dylib] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-15391-2557389624/source/extensions/PythonQt_QtAll&#x27;
make[1]: *** [Makefile:54: sub-PythonQt_QtAll-make_first] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-15391-2557389624/source/extensions&#x27;
make: *** [Makefile:108: sub-extensions-make_first] Error 2</pre>

python314Packages.python-qt-qt6
<pre>ld: warning: dylib (/nix/store/nmyqs1v31s1274ry57q4l31sq64qdqy1-qtdeclarative-6.10.1/lib/QtQml.framework/QtQml) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/9fppq8gfy7j8g7k62my3zdpgiwxr705p-qtpositioning-6.10.1/lib/QtPositioning.framework/QtPositioning) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/p4lhvmp0qc7pwd4ngq033m1kshhqgxwy-cups-2.4.16-lib/lib/libcups.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/sbp7sp9a43cvdlc98h0997flifb9gfn7-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.0)
Undefined symbols for architecture x86_64:
  &quot;PythonQt_init_QtQml(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtSvg(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtQuick(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtUiTools(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:460: ../../lib/libPythonQt_QtAll-Qt6-Python3.14.3.2.0.dylib] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-15391-2557389625/source/extensions/PythonQt_QtAll&#x27;
make[1]: *** [Makefile:54: sub-PythonQt_QtAll-make_first] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-15391-2557389625/source/extensions&#x27;
make: *** [Makefile:108: sub-extensions-make_first] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- kdePackages.python-qt (python313Packages.python-qt-qt6, qt6Packages.python-qt)
- python314Packages.python-qt-qt6

  :white_check_mark: 2 packages built:

- python-qt (libsForQt5.python-qt, python313Packages.python-qt)
- python314Packages.python-qt

---

Error logs: `aarch64-darwin`

kdePackages.python-qt
<pre>ld: warning: dylib (/nix/store/hpszjrsb87220nkp76drm56zs67icrmp-qtdeclarative-6.10.1/lib/QtQml.framework/QtQml) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/injw0wi1kk89pbrlyahnrjzj2sqj32jq-qtpositioning-6.10.1/lib/QtPositioning.framework/QtPositioning) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/snkk7052rxngiln2gmrjz3x8carcfvhi-cups-2.4.16-lib/lib/libcups.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/axw3iz1kfaq6nir6jj1vk5a0g1nfg0wk-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.0)
Undefined symbols for architecture arm64:
  &quot;PythonQt_init_QtQml(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtSvg(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtQuick(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtUiTools(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:460: ../../lib/libPythonQt_QtAll-Qt6-Python3.13.3.2.0.dylib] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6435-1911157820/source/extensions/PythonQt_QtAll&#x27;
make[1]: *** [Makefile:54: sub-PythonQt_QtAll-make_first] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-6435-1911157820/source/extensions&#x27;
make: *** [Makefile:108: sub-extensions-make_first] Error 2</pre>

python314Packages.python-qt-qt6
<pre>ld: warning: dylib (/nix/store/hpszjrsb87220nkp76drm56zs67icrmp-qtdeclarative-6.10.1/lib/QtQml.framework/QtQml) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/injw0wi1kk89pbrlyahnrjzj2sqj32jq-qtpositioning-6.10.1/lib/QtPositioning.framework/QtPositioning) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/snkk7052rxngiln2gmrjz3x8carcfvhi-cups-2.4.16-lib/lib/libcups.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/axw3iz1kfaq6nir6jj1vk5a0g1nfg0wk-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (13.0)
Undefined symbols for architecture arm64:
  &quot;PythonQt_init_QtQml(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtSvg(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtQuick(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
  &quot;PythonQt_init_QtUiTools(_object*)&quot;, referenced from:
      PythonQt_QtAll::init() in PythonQt_QtAll.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:460: ../../lib/libPythonQt_QtAll-Qt6-Python3.14.3.2.0.dylib] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6435-1911157822/source/extensions/PythonQt_QtAll&#x27;
make[1]: *** [Makefile:54: sub-PythonQt_QtAll-make_first] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-6435-1911157822/source/extensions&#x27;
make: *** [Makefile:108: sub-extensions-make_first] Error 2</pre>
