From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxxopts: fix broken pkgconfig dependency on icu-cu
Date: Tue, 07 Oct 2025 10:38:45 +0000
Message-ID: <449312.c3376302846@nixpkgs.nixlore.dev>
In-Reply-To: <449312@nixpkgs.nixlore.dev>
References: <449312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449312#issuecomment-3376302846
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449312`
Commit: `313196be92f7c941f21cde338c48b0dd106da1a1`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- osmscout-server
- python312Packages.deepsearch-glm
- python312Packages.deepsearch-glm.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python313Packages.deepsearch-glm
- python313Packages.deepsearch-glm.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- tremotesf

  :white_check_mark: 11 packages built:

- avizo
- bt-migrate
- cxxopts
- nwg-panel
- nwg-panel.dist
- opensplat
- opensplatWithCuda
- pamixer
- protonmail-export
- sofa
- valhalla

---

Error logs: `x86_64-linux`

python312Packages.deepsearch-glm
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jrmxrzvcszx28bx2p8rq5r6k600b0x2z-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k0ahf0jr5p2xhj72ab2zbaba3si2dd7i-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/api.py&quot;, line 58, in build_wheel
    return WheelBuilder.make_in(
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/k0ahf0jr5p2xhj72ab2zbaba3si2dd7i-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
  File &quot;/nix/store/k0ahf0jr5p2xhj72ab2zbaba3si2dd7i-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
  File &quot;/nix/store/k0ahf0jr5p2xhj72ab2zbaba3si2dd7i-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
  File &quot;/nix/store/k0ahf0jr5p2xhj72ab2zbaba3si2dd7i-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
  File &quot;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.deepsearch-glm
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/j6yv5qb424ykz8c2xkbs8kda5pa64xxl-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j6yv5qb424ykz8c2xkbs8kda5pa64xxl-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
    ~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/j6yv5qb424ykz8c2xkbs8kda5pa64xxl-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j6yv5qb424ykz8c2xkbs8kda5pa64xxl-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

tremotesf
<pre>[ 93%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.portal.Notification.cpp.o
[ 93%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.Notifications.cpp.o
[ 94%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.FileManager1.cpp.o
[ 95%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/GFLEUOY6XJ/qrc_status.cpp.o
[ 96%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/WQVHVUYMN6/qrc_translations.cpp.o
[ 97%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/EWIEGA46WW/qrc_resources.cpp.o
[ 97%] Built target tremotesf_objects
[ 97%] Built target tremotesf_autogen_timestamp_deps
[ 98%] Automatic MOC for target tremotesf
[ 98%] Built target tremotesf_autogen
[100%] Building CXX object src/CMakeFiles/tremotesf.dir/tremotesf_autogen/mocs_compilation.cpp.o
[100%] Building CXX object src/CMakeFiles/tremotesf.dir/startup/main.cpp.o
[100%] Linking CXX executable tremotesf
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: warning: libicuuc.so.76, needed by /nix/store/8bz54yy1s5mdvl941hrlhaarak9hqafm-qtbase-6.9.2/lib/libQt6Core.so.6.9.2, may conflict with libicuuc.so.74
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: CMakeFiles/tremotesf_objects.dir/startup/commandlineparser.cpp.o: undefined reference to symbol &#x27;_ZN6icu_768ByteSinkD2Ev&#x27;
/nix/store/7h3qnwgvkw6z2r8lq4j5mks4l6r5x2cq-binutils-2.44/bin/ld: /nix/store/hpyfq2n0qr4qj3z1f7d2diw8sql5m84f-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/tremotesf.dir/build.make:309: src/tremotesf] Error 1
make[1]: *** [CMakeFiles/Makefile2:349: src/CMakeFiles/tremotesf.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

All logs: https://gist.github.com/Scrumplex/5f36fbc566c065a9ead43ab1a28835ee
