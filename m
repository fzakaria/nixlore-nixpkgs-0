From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxxopts: fix broken pkgconfig dependency on icu-cu
Date: Tue, 07 Oct 2025 03:02:43 +0000
Message-ID: <449312.c3374989378@nixpkgs.nixlore.dev>
In-Reply-To: <449312@nixpkgs.nixlore.dev>
References: <449312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449312#issuecomment-3374989378
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449312`
Commit: `e40c5a6f86fb82f1fba3148e8a24325f0096213b`

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- opensplatWithCuda
- osmscout-server
- python312Packages.deepsearch-glm
- python312Packages.deepsearch-glm.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.deepsearch-glm
- python313Packages.deepsearch-glm.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- tremotesf

  :white_check_mark: 10 packages built:

- avizo
- bt-migrate
- cxxopts
- nwg-panel
- nwg-panel.dist
- opensplat
- pamixer
- protonmail-export
- sofa
- valhalla

---

Error logs: `aarch64-linux`

python312Packages.deepsearch-glm
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xlza4p11vy30pjkhskaxyaxbwm2jpqsc-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/srwxwvnir0lzmlqaf21gd4cy17455n8q-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/api.py&quot;, line 58, in build_wheel
    return WheelBuilder.make_in(
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/srwxwvnir0lzmlqaf21gd4cy17455n8q-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
  File &quot;/nix/store/srwxwvnir0lzmlqaf21gd4cy17455n8q-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
  File &quot;/nix/store/srwxwvnir0lzmlqaf21gd4cy17455n8q-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
  File &quot;/nix/store/srwxwvnir0lzmlqaf21gd4cy17455n8q-python3.12-poetry-core-2.2.0/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
  File &quot;/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.deepsearch-glm
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/mimdypy8nazgmhil170lrh3q3zfvy0js-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mimdypy8nazgmhil170lrh3q3zfvy0js-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
    ~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/mimdypy8nazgmhil170lrh3q3zfvy0js-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mimdypy8nazgmhil170lrh3q3zfvy0js-python3.13-poetry-core-2.2.0/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

tremotesf
<pre>[ 93%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.portal.Notification.cpp.o
[ 93%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.Notifications.cpp.o
[ 94%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_dbus_generated/org.freedesktop.FileManager1.cpp.o
[ 95%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/WQVHVUYMN6/qrc_translations.cpp.o
[ 96%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/GFLEUOY6XJ/qrc_status.cpp.o
[ 97%] Building CXX object src/CMakeFiles/tremotesf_objects.dir/tremotesf_objects_autogen/EWIEGA46WW/qrc_resources.cpp.o
[ 97%] Built target tremotesf_objects
[ 97%] Built target tremotesf_autogen_timestamp_deps
[ 98%] Automatic MOC for target tremotesf
[ 98%] Built target tremotesf_autogen
[100%] Building CXX object src/CMakeFiles/tremotesf.dir/startup/main.cpp.o
[100%] Building CXX object src/CMakeFiles/tremotesf.dir/tremotesf_autogen/mocs_compilation.cpp.o
[100%] Linking CXX executable tremotesf
/nix/store/7s6vdx40nsh9vm0n1hd27sd8shs9jkp4-binutils-2.44/bin/ld: warning: libicuuc.so.76, needed by /nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/lib/libQt6Core.so.6.9.2, may conflict with libicuuc.so.74
/nix/store/7s6vdx40nsh9vm0n1hd27sd8shs9jkp4-binutils-2.44/bin/ld: CMakeFiles/tremotesf_objects.dir/startup/commandlineparser.cpp.o: undefined reference to symbol &#x27;_ZN6icu_768ByteSinkD2Ev&#x27;
/nix/store/7s6vdx40nsh9vm0n1hd27sd8shs9jkp4-binutils-2.44/bin/ld: /nix/store/49c2z6b9vag5m55ahg4ahzfa5l0z4hy9-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/tremotesf.dir/build.make:309: src/tremotesf] Error 1
make[1]: *** [CMakeFiles/Makefile2:349: src/CMakeFiles/tremotesf.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
