From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk{8,11}: fix build with gcc15
Date: Mon, 15 Dec 2025 21:19:21 +0000
Message-ID: <471069.c3657650902@nixpkgs.nixlore.dev>
In-Reply-To: <471069@nixpkgs.nixlore.dev>
References: <471069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471069#issuecomment-3657650902
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471069`
Commit: `e5953fc9509b3a2359214888bc3a4d2762f117a4`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- conduktor
- corretto11
- corretto11.debug
- javaPackages.compiler.corretto11
- javaPackages.compiler.corretto11.debug
- openmodelica.combined
- openmodelica.omedit
- openmodelica.omshell

  :x: 32 packages failed to build:

- elasticsearch (elasticsearch7)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- envoy
- linuxKernel.packages.linux_5_10.virtualbox
- logstash (logstash7)
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- modrinth-app
- modrinth-app-unwrapped
- openmodelica.omcompiler
- openmodelica.omlibrary
- openmodelica.omparser
- openmodelica.omplot
- openmodelica.omsimulator
- pomerium
- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.databricks-connect
- python313Packages.databricks-connect.dist
- python313Packages.monosat
- python313Packages.monosat.dist
- xtreemfs

  :white_check_mark: 202 packages built:

- DisnixWebService
- adoptopenjdk-icedtea-web
- aeron
- aeron-cpp
- androidenv.androidPkgs.tools
- androidenv.test-suite
- apache-directory-server
- armitage
- astral
- atlassian-plugin-sdk
- brmodelo
- buck
- cassandra (cassandra_4)
- charles3
- charles4
- dafny
- dbus_java
- diffoscope
- diffoscope.dist
- diffoscope.man
- dirbuster
- domination
- drip
- e-imzo
- eclair
- elasticmq-server-bin
- fiji
- freemind
- freetts
- galen
- gdlauncher-carbon
- gephi
- global-platform-pro
- gremlin-console
- gremlin-server
- groove
- hadoop2
- hadoop_3_3
- hbase (hbase2, hbase_2_6)
- hbase3 (hbase_3_0)
- hbase_2_4
- hbase_2_5
- hdos
- ili2c
- irpf
- janusgraph
- jasmin
- javaCup
- jdk11 (javaPackages.compiler.openjdk11, openjdk11)
- jdk11.debug (javaPackages.compiler.openjdk11.debug, openjdk11.debug)
- jdk8 (javaPackages.compiler.openjdk8, openjdk8)
- jdk8.debug (javaPackages.compiler.openjdk8.debug, openjdk8.debug)
- jre8 (jdk8.jre, jre8.debug, jre8.jre, openjdk8.jre)
- javacc
- jdepend
- jdk11_headless (openjdk11_headless)
- jdk11_headless.debug (openjdk11_headless.debug)
- jdk8_headless (openjdk8_headless)
- jdk8_headless.debug (openjdk8_headless.debug)
- jre8_headless (jdk8_headless.jre, jre8_headless.debug, jre8_headless.jre, openjdk8_headless.jre)
- jflap
- jibri
- jigasi
- jing-trang
- jitsi
- jmol
- jogl
- jpexs
- jprofiler
- jpsxdec
- jquake
- jre11_minimal
- jupyter-all
- jxplorer
- kawa
- keystore-explorer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- libmatthew_java
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxKernel.packages.linux_6_17.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- logstash7-oss
- mercury
- microsoft-identity-broker
- minecraftServers.vanilla-1-10
- minecraftServers.vanilla-1-11
- minecraftServers.vanilla-1-12
- minecraftServers.vanilla-1-13
- minecraftServers.vanilla-1-14
- minecraftServers.vanilla-1-15
- minecraftServers.vanilla-1-16
- minecraftServers.vanilla-1-2
- minecraftServers.vanilla-1-3
- minecraftServers.vanilla-1-4
- minecraftServers.vanilla-1-5
- minecraftServers.vanilla-1-6
- minecraftServers.vanilla-1-7
- minecraftServers.vanilla-1-8
- minecraftServers.vanilla-1-9
- monosat
- mozart2
- munin
- nf-test
- nifi
- notmuch-bower
- opentsdb
- pdfstudio2021
- perl538Packages.InlineJava
- perl538Packages.InlineJava.devdoc
- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.InlineJava (perl540Packages.InlineJava)
- perlPackages.InlineJava.devdoc (perl540Packages.InlineJava.devdoc)
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)
- pmd
- prismlauncher
- processing
- protege
- protege-distribution
- python312Packages.adb-enhanced
- python312Packages.adb-enhanced.dist
- python312Packages.databricks-connect
- python312Packages.databricks-connect.dist
- python313Packages.adb-enhanced
- python313Packages.adb-enhanced.dist
- roomeqwizard
- rundeck-cli
- scala-runners
- scalafix
- scli
- signal-cli
- slipstream
- structorizer
- tests.pkgs-lib.formats-tests
- tests.pkgs-lib.java-properties.jdk11
- textidote
- tlaplus
- udig
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
- weka
- xmage
- xmloscopy
- zkfuse
- zookeeper
- zookeeper_mt

---

Error logs: `x86_64-linux`

modrinth-app-unwrapped
<pre>  2025-12-15T21:16:55.595+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Daemon will be stopped at the end of the build
  2025-12-15T21:16:55.595+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Stop as soon as idle requested. The daemon is busy
  2025-12-15T21:16:55.595+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon stop has been requested. Sleeping until state changes.
  2025-12-15T21:16:55.595+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] The daemon has started executing the build.
  2025-12-15T21:16:55.595+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] Executing build with daemon context: DefaultDaemonContext[uid=777bc4f6-f73e-4fa5-bb09-bbeb87dde46f,javaHome=/nix/store/5h3w9dfbz1k0mqlslv31qzcyfhjh6sal-openjdk-11.0.29+7/lib/openjdk,javaVersion=11,javaVendor=Oracle Corporation,daemonRegistryDir=/build/tmp.YMxV4WNR0g/daemon,pid=14321,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/build/tmp.pLjrO7wlmn/keystore,-Djavax.net.ssl.trustStorePassword=WGBPEMVA7S5Z4MI3,-Duser.country=US,-Duser.language=en,-Duser.variant]----- End of the daemon log -----

  JVM crash log found: file:///build/source/packages/app-lib/java/hs_err_pid14321.log

  FAILURE: Build failed with an exception.

  * What went wrong:
  Gradle build daemon disappeared unexpectedly (it may have been killed or may have crashed)

  * Try:
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights.
  &gt; Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

openmodelica.omcompiler
<pre>libtool: link: ranlib .libs/libffi_convenience.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libffi_convenience.la&quot; &amp;&amp; ln -s &quot;../libffi_convenience.la&quot; &quot;libffi_convenience.la&quot; )
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=link clang  -O3 -Wall -fexceptions -no-undefined -version-info `grep -v &#x27;^#&#x27; ../libtool-version`   &#x27;-Wl,--no-as-needed&#x27; &#x27;-Wl,--disable-new-dtags&#x27; &#x27;-Wl,-rpath-link,/build/OpenModelica-49be4fa/build/lib/x86_64-linux-gnu/omc&#x27;  -Wl,--no-as-needed -Wl,--disable-new-dtags -Wl,-rpath-link,/build/OpenModelica-49be4fa/build/lib/x86_64-linux-gnu/omc -o libffi.la -rpath /build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/install/lib src/prep_cif.lo src/types.lo src/raw_api.lo src/java_raw_api.lo src/closures.lo  src/x86/ffi64.lo src/x86/unix64.lo src/x86/ffiw64.lo src/x86/win64.lo
libtool: link: ar cr .libs/libffi.a  src/prep_cif.o src/types.o src/raw_api.o src/java_raw_api.o src/closures.o src/x86/ffi64.o src/x86/unix64.o src/x86/ffiw64.o src/x86/win64.o
libtool: link: ranlib .libs/libffi.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libffi.la&quot; &amp;&amp; ln -s &quot;../libffi.la&quot; &quot;libffi.la&quot; )
make[6]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/x86_64-pc-linux-gnu&#x27;
make[5]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/x86_64-pc-linux-gnu&#x27;
make[4]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/x86_64-pc-linux-gnu&#x27;
MAKE x86_64-pc-linux-gnu : 0 * all-configured
make[4]: Entering directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/x86_64-pc-linux-gnu&#x27;
make[4]: *** No rule to make target &#x27;all-configured&#x27;.  Stop.
make[4]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi/x86_64-pc-linux-gnu&#x27;
make[3]: *** [Makefile:3738: all-configured] Error 2
make[3]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler/3rdParty/libffi&#x27;
make[2]: *** [Makefile.common:686: libffi] Error 2
make[2]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler&#x27;
make[1]: *** [Makefile:104: omc-bootstrapped] Error 2
make[1]: Leaving directory &#x27;/build/OpenModelica-49be4fa/OMCompiler&#x27;
make: *** [Makefile:12: omc.skip] Error 2</pre>

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mkq66s3casf8bvdm55f4wvglgb4b350d-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/mkq66s3casf8bvdm55f4wvglgb4b350d-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.databricks-connect
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/fc27hdv5282nhyxc67ibpz21sfm1ry5h-python3.13-databricks-connect-11.3.40/lib/python3.13/site-packages/pyspark/__init__.py&quot;, line 60, in &lt;module&gt;
    from pyspark.broadcast import Broadcast
  File &quot;/nix/store/fc27hdv5282nhyxc67ibpz21sfm1ry5h-python3.13-databricks-connect-11.3.40/lib/python3.13/site-packages/pyspark/broadcast.py&quot;, line 38, in &lt;module&gt;
    from typing.io import BinaryIO  # type: ignore[import]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;typing.io&#x27;; &#x27;typing&#x27; is not a package</pre>

python313Packages.monosat
<pre>  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/bf4lwr2cxcwzxgi7ww08v831f01sxr8f-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/bf4lwr2cxcwzxgi7ww08v831f01sxr8f-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

xtreemfs
<pre>      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
./google/protobuf/stubs/common.h:382:11: note: in definition of macro &#x27;GOOGLE_COMPILE_ASSERT&#x27;
  382 |           msg[bool(expr) ? 1 : -1]
      |           ^~~
ar: `u&#x27; modifier ignored since `D&#x27; is the default (see `U&#x27;)
ar: `u&#x27; modifier ignored since `D&#x27; is the default (see `U&#x27;)
client_thirdparty: ...completed building required Google protobuf library.
cmake -Hcpp -B/build/source/cpp/build --check-build-system CMakeFiles/Makefile.cmake 0
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!
make: *** [Makefile:273: client] Error 1</pre>

---

`elasticsearch` and other packages from elastic failed with 403 fetching `src` (tried to download it in browser and `nix-prefetch-url` but that did not work for some reason).
Other failures seem unrelated.
