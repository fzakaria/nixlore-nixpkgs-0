From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: restore JDK detection in launcher
Date: Thu, 26 Nov 2026 09:46:10 +0000
Message-ID: <593503.c7188445244@nixpkgs.nixlore.dev>
In-Reply-To: <593503@nixpkgs.nixlore.dev>
References: <593503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593503#issuecomment-7188445244
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593503 --package pattypan --package sweethome3d --package wpcleaner --package jameica --package jailer --package ili2c --package java-cup --package freetts --package validator-nu --package domination --package jedit --package jffi --package freemind --package sweethome3d-furniture-editor --package python3Packages.jpype1 --package hexgui --package mysql_jdbc --package brmodelo --package ant --package gogui --package disnix-web-service --package tvbrowser --package jna --package dataexplorer --package javacc --package libreoffice-qt-stable --package sleuthkit --package abcl --package dayon --package i2p --package jasmin --package java-service-wrapper --package jpsxdec --package calcoo --package mkgmap-splitter --package sweethome3d-textures-editor --package jogl --package axis2 --package jython --package libreoffice-stable --package mkgmap --package arduino-core-unwrapped --package peergos --package polymake --package projectlibre --package jetbrains.jcef-21 --package kawa --package rtg-tools --package textidote --package jing-trang --package davmail --package jdepend --package jetbrains.jcef`
Commit: `219cecc3293780dc81f8c1813283a4536a38d5cf`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- jogl
- jetbrains.jcef-21
- peergos
- textidote
- jetbrains.jcef
- polymake
- libreoffice-stable
- libreoffice-qt-stable

  ✅ 45 packages built:

- abcl
- ant
- arduino-core-unwrapped
- brmodelo
- calcoo
- axis2
- dayon
- disnix-web-service
- freemind
- freetts
- gogui
- i2p
- ili2c
- hexgui
- jameica
- jasmin
- java-cup
- java-service-wrapper
- javacc
- jdepend
- jedit
- domination
- jffi
- jing-trang
- jna
- jpsxdec
- jython
- kawa
- jailer
- mysql_jdbc
- mkgmap-splitter
- mkgmap
- davmail
- python3Packages.jpype1
- projectlibre
- sleuthkit
- rtg-tools
- sweethome3d-furniture-editor
- sweethome3d-textures-editor
- tvbrowser
- validator-nu
- sweethome3d
- pattypan
- dataexplorer
- wpcleaner

---
### `aarch64-linux`

  ❌ 35 packages failed to build:

- javacc
- jdepend
- jedit
- java-service-wrapper
- i2p
- abcl
- jna
- freemind
- jpsxdec
- jython
- jameica
- jffi
- jing-trang
- freetts
- kawa
- mysql_jdbc
- disnix-web-service
- projectlibre
- python3Packages.jpype1
- sleuthkit
- jogl
- tvbrowser
- textidote
- wpcleaner
- jetbrains.jcef-21
- mkgmap-splitter
- mkgmap
- jailer
- pattypan
- polymake
- validator-nu
- peergos
- jetbrains.jcef
- libreoffice-stable
- libreoffice-qt-stable

  ✅ 15 packages built:

- ant
- hexgui
- axis2
- gogui
- calcoo
- jasmin
- java-cup
- arduino-core-unwrapped
- ili2c
- dayon
- brmodelo
- sweethome3d-textures-editor
- sweethome3d-furniture-editor
- domination
- davmail

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- jogl
- textidote
- sleuthkit
- wpcleaner
- validator-nu

  ✅ 29 packages built:

- ant
- hexgui
- dayon
- javacc
- ili2c
- abcl
- freetts
- jna
- axis2
- jython
- kawa
- calcoo
- java-cup
- mysql_jdbc
- jasmin
- jing-trang
- jedit
- python3Packages.jpype1
- projectlibre
- brmodelo
- jpsxdec
- davmail
- jameica
- pattypan
- gogui
- mkgmap
- mkgmap-splitter
- domination
- jailer

---

Error logs: `x86_64-linux`

jogl
<pre>generate.java:

BUILD FAILED
/build/gluegen/make/build.xml:1105: The following error occurred while executing this line:
/build/gluegen/make/build.xml:751: The following error occurred while executing this line:
/build/gluegen/make/build.xml:710: Problem: failed to create task or type antlr
Cause: the class org.apache.tools.ant.taskdefs.optional.ANTLR was not found.
        This looks like one of Ant&#x27;s optional components.
Action: Check that the appropriate optional JAR exists in
        -/nix/store/fzbbr4nsrqq91g3dnszfw6l2nqbwqlvj-ant-1.10.18/share/ant/lib
        -/build/.ant/lib
        -a directory added on the command line with the -lib argument

Do not panic, this is a common problem.
The commonest cause is a missing JAR.

This is not a bug; it is a configuration problem

Total time: 3 seconds</pre>

jetbrains.jcef-21
<pre>In file included from /build/source/remote/CrashHandler.cpp:2:
/build/source/remote/log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[347/362] Building CXX object remote/CMakeFiles/cef_server.dir/handlers/RemoteDialogHandler.cpp.o
In file included from /build/source/remote/handlers/../RpcExecutor.h:6,
                 from /build/source/remote/handlers/RemoteDialogHandler.cpp:3:
/build/source/remote/handlers/../log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[348/362] Building CXX object remote/CMakeFiles/cef_server.dir/callback/RemotePdfPrintCallback.cpp.o
In file included from /build/source/remote/callback/../RpcExecutor.h:6,
                 from /build/source/remote/callback/../RemoteObjects.h:5,
                 from /build/source/remote/callback/RemotePdfPrintCallback.h:4,
                 from /build/source/remote/callback/RemotePdfPrintCallback.cpp:1:
/build/source/remote/callback/../log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[349/362] Building CXX object remote/CMakeFiles/cef_server.dir/DebugInfo.cpp.o
[350/362] Building CXX object remote/CMakeFiles/cef_server.dir/__/native/critical_wait_posix.cpp.o</pre>

peergos
<pre>      [zip] Updating zip: /build/source/server/Peergos.jar
      [zip] Updating zip: /build/source/server/Peergos.jar
    [mkdir] Created dir: /build/source/META-INF
      [zip] Updating zip: /build/source/server/Peergos.jar
     [exec] Removed 810 entries from /build/source/server/Peergos.jar, 103170255 -&gt; 101383975 bytes
   [delete] Deleting directory /build/source/META-INF

BUILD SUCCESSFUL
Total time: 5 minutes 11 seconds
buildPhase completed in 5 minutes 12 seconds
Running phase: installPhase
install: creating directory &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0&#x27;
install: creating directory &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/share&#x27;
install: creating directory &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/share/java&#x27;
&#x27;server/Peergos.jar&#x27; -&gt; &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/share/java/peergos.jar&#x27;
install: creating directory &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/native-lib&#x27;
&#x27;/nix/store/673qbzsaqdxwhpn7c3rmw9801ncfl2gk-tweetnacl-0-unstable-2025-11-06/lib/libtweetnacl.so&#x27; -&gt; &#x27;/nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/native-lib/libtweetnacl.so&#x27;
Running phase: fixupPhase
stripping java archives in /nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0
stripping java archive /nix/store/klc0vqwfd25rb9ikwv9fagn3576cnvby-peergos-1.43.0/share/java/peergos.jar</pre>

textidote
<pre>    [junit]
    [junit] Running ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Testsuite: ca.uqac.lif.textidote.rules.CheckSubsectionsTest
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.115 sec
    [junit] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.115 sec
    [junit]
[junitreport] Processing /build/textidote-populated-src-0.8.3/tests/junit/TESTS-TestSuites.xml to /tmp/null688191768
[junitreport] Loading stylesheet file:/nix/store/fzbbr4nsrqq91g3dnszfw6l2nqbwqlvj-ant-1.10.18/share/ant/lib/ant-junit.jar!/org/apache/tools/ant/taskdefs/optional/junit/xsl/junit-frames.xsl
[junitreport] Transform time: 796ms
[junitreport] Deleting: /tmp/null688191768
[jacoco:report] Loading execution data file /build/textidote-populated-src-0.8.3/tests/junit/jacoco.exec
[jacoco:report] Writing bundle &#x27;TeXtidote&#x27; with 47 classes

BUILD SUCCESSFUL
Total time: 1 minute 7 seconds
checkPhase completed in 1 minutes 7 seconds
Running phase: installPhase
Running phase: fixupPhase
stripping java archives in /nix/store/mmi6cnqry4rqcj7lcf3awpsl7ds8vc4j-textidote-0.8.3
stripping java archive /nix/store/mmi6cnqry4rqcj7lcf3awpsl7ds8vc4j-textidote-0.8.3/share/textidote/textidote.jar</pre>

jetbrains.jcef
<pre>[346/362] Building CXX object remote/CMakeFiles/cef_server.dir/CrashHandler.cpp.o
In file included from /build/source/remote/CrashHandler.cpp:2:
/build/source/remote/log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[347/362] Building CXX object remote/CMakeFiles/cef_server.dir/handlers/RemoteJSDialogHandler.cpp.o
In file included from /build/source/remote/handlers/../RpcExecutor.h:6,
                 from /build/source/remote/handlers/RemoteJSDialogHandler.cpp:3:
/build/source/remote/handlers/../log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[348/362] Building CXX object remote/CMakeFiles/cef_server.dir/callback/RemotePdfPrintCallback.cpp.o
In file included from /build/source/remote/callback/../RpcExecutor.h:6,
                 from /build/source/remote/callback/../RemoteObjects.h:5,
                 from /build/source/remote/callback/RemotePdfPrintCallback.h:4,
                 from /build/source/remote/callback/RemotePdfPrintCallback.cpp:1:
/build/source/remote/callback/../log/Log.h:96:9: warning: &#x27;__FILE_NAME__&#x27; redefined [-Wbuiltin-macro-redefined]
   96 | #define __FILE_NAME__  __FILE__
      |         ^~~~~~~~~~~~~
[349/362] Building CXX object remote/CMakeFiles/cef_server.dir/__/native/critical_wait_posix.cpp.o</pre>

polymake
<pre>[167/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-edge.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[168/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-eliminate_denominators_entire.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[169/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-erase.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[170/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-eliminate_denominators_entire_affine.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[171/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-det.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[172/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-eliminate_denominators_in_rows.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[173/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-fac.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[174/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-fibonacci.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[175/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-fibonacci2.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[176/1674] COMPILE /build/polymake-4.15/build/Opt/apps/common/cpperl/auto-ext_gcd.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>

---

Error logs: `aarch64-linux`

javacc
<pre>     [echo] File &quot;TreeTreeConstants.java&quot; is being rebuilt.
     [echo] File &quot;JJTTreeState.java&quot; is being rebuilt.
     [echo] Annotated grammar generated successfully in out-dir/Tree.jj
     [echo]
     [echo] Test 8 - Regenerate JJtree Nodes
   [delete] Deleting: /build/source/test/javaFiles/out-dir/SimpleNode.java
     [copy] Copying 1 file to /build/source/test/javaFiles/out-dir
     [echo] Java Compiler Compiler Version 7.0.13 (Tree Builder)
     [echo] (type &quot;jjtree&quot; with no arguments for help)
     [echo] Reading from file Tree.jjt . . .
     [echo] opt:java
     [echo] File &quot;Node.java&quot; is being rebuilt.
     [echo] File &quot;TreeTreeConstants.java&quot; is being rebuilt.
     [echo] File &quot;JJTTreeState.java&quot; is being rebuilt.
     [echo] Annotated grammar generated successfully in out-dir/Tree.jj
     [echo] Warning: SimpleNode.java: Generated using incompatible options. Please rename or delete this file so that a new one can be generated for you.
     [echo]
     [echo] Test 9 - Incompatible JJtree Nodes
   [delete] Deleting: /build/source/test/javaFiles/out-dir/SimpleNode.java
     [copy] Copying 1 file to /build/source/test/javaFiles/out-dir</pre>

java-service-wrapper
<pre>     [exec]       |                  ^
     [exec] property.c: In function &#x27;evaluateEnvironmentVariables&#x27;:
     [exec] property.c:479:15: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
     [exec]   479 |         start = _tcschr(in, TEXT(&#x27;%&#x27;));
     [exec]       |               ^
     [exec] property.c: In function &#x27;isSpecialProperty&#x27;:
     [exec] property.c:1568:25: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
     [exec]  1568 |                 wildPos = _tcschr(pattern, TEXT(&#x27;*&#x27;));
     [exec]       |                         ^
     [exec] logger.c: In function &#x27;hasDuplicateToken&#x27;:
     [exec] logger.c:789:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
     [exec]   789 |     ptr = _tcsstr(log_file_path, token);
     [exec]       |         ^
     [exec] logger_file.c: In function &#x27;sortFilesNamesSmart&#x27;:
     [exec] logger_file.c:313:15: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
     [exec]   313 |     dateToken = _tcsstr(pattern, TEXT(&quot;?&quot;));
     [exec]       |               ^
     [exec] logger_file.c:314:14: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
     [exec]   314 |     numToken = _tcsstr(pattern, TEXT(&quot;*&quot;));
     [exec]       |              ^</pre>

abcl
<pre>     [java] ; (DEFUN MAKE-INSTANCE-STANDARD-ACCESSOR-METHOD ...)
     [java] ; (DEFUN ADD-READER-METHOD ...)
     [java] ; (DEFUN ADD-WRITER-METHOD ...)
     [java] ; (DEFMACRO ATOMIC-DEFGENERIC ...)
     [java] ; (DEFMACRO REDEFINE-CLASS-FORWARDER ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-NAME ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-NAME) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-SLOTS ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-SLOTS) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-DIRECT-SLOTS ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-DIRECT-SLOTS) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-LAYOUT ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-LAYOUT) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-DIRECT-SUPERCLASSES ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-DIRECT-SUPERCLASSES) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-DIRECT-SUBCLASSES ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-DIRECT-SUBCLASSES) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-DIRECT-METHODS ...)
     [java] ; (REDEFINE-CLASS-FORWARDER (SETF CLASS-DIRECT-METHODS) ...)
     [java] ; (REDEFINE-CLASS-FORWARDER CLASS-PRECEDENCE-LIST ...)</pre>

freemind
<pre>Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/svg/batik-svg-dom.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/svg/xml-apis-ext.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/svg/xml-apis-ext.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/svg/batik-script.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/svg/batik-script.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/map/JMapViewer.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/map/JMapViewer.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/map/map_plugin.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/map/map_plugin.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/collaboration/socket/socket_plugin.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/collaboration/socket/socket_plugin.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/script/scripting_plugin.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/script/scripting_plugin.jar
stripping java archive /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/script/groovy-all-1.5.6.jar
Normalized /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1/share/freemind/plugins/script/groovy-all-1.5.6.jar
shrinking RPATHs of ELF executables and libraries in /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1
checking for references to /build/ in /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1...
patching script interpreter paths in /nix/store/kv3nwrq3m1qc9b5lmqh4wk5dvjx5j6h5-freemind-1.0.1
Read from remote host aarch64-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>

jameica
<pre>stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/org.eclipse.equinox.common-3.17.0.jar
strip-nondeterminism: /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/org.eclipse.equinox.common-3.17.0.jar: ignoring signed JAR file
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/activation-1.1.1.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/activation-1.1.1.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/jakarta.activation-api-2.1.3.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/jakarta.activation-api-2.1.3.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/commons-logging-1.2.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/commons-logging-1.2.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/commons-collections-3.2.2.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/commons-collections-3.2.2.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/javax.annotation-api-1.3.2.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/javax.annotation-api-1.3.2.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/h2-1.4.199.jar
Normalized /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/h2-1.4.199.jar
stripping java archive /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/bcprov-jdk18on-1.72.jar
strip-nondeterminism: /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/share/jameica-2.12.0/bcprov-jdk18on-1.72.jar: ignoring signed JAR file
shrinking RPATHs of ELF executables and libraries in /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0
checking for references to /build/ in /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0...
patching script interpreter paths in /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0
stripping (with command strip and flags -S -p) in /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/lib /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/libexec /nix/store/kj5kz29ca1x9g6dn829k073ajvpss053-jameica-2.12.0/bin</pre>

freetts
<pre>    [javac] /build/source/freetts-1.2.2/build.xml:131: warning: &#x27;includeantruntime&#x27; was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 131 source files to /build/source/freetts-1.2.2/bld/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 1.4
    [javac] warning: [options] source value 1.4 is obsolete and will be removed in a future release
    [javac] warning: [options] target value 1.4 is obsolete and will be removed in a future release
    [javac] warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
    [javac] 4 warnings

check_kal8_db.isUpToDate:

kal8_db:
     [java] Loading cmu_us_kal.txt
     [java] Dumping cmu_us_kal.bin
     [java] Dumping cmu_us_kal.idx

check_kal16_db.isUpToDate:

kal16_db:
     [java] Loading cmu_us_kal16.txt
     [java] Dumping cmu_us_kal16.bin</pre>

sleuthkit
<pre>/nix/store/sk3qm046hqqliagrn2kc5zyikrjg2fnm-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../..  -Wall -Wextra -Wno-unused-parameter -g -O2 -c -o unsupported_types.lo unsupported_types.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c logical_img.c  -fPIC -DPIC -o .libs/logical_img.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c vhd.c  -fPIC -DPIC -o .libs/vhd.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c unsupported_types.c  -fPIC -DPIC -o .libs/unsupported_types.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c raw.c  -fPIC -DPIC -o .libs/raw.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c mult_files.c  -fPIC -DPIC -o .libs/mult_files.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c img_types.c  -fPIC -DPIC -o .libs/img_types.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c aff.c  -fPIC -DPIC -o .libs/aff.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c vmdk.c  -fPIC -DPIC -o .libs/vmdk.o
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c img_io.c  -fPIC -DPIC -o .libs/img_io.o
libtool: compile:  g++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c img_open.cpp  -fPIC -DPIC -o .libs/img_open.o
libtool: compile:  g++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c ewf.cpp  -fPIC -DPIC -o .libs/ewf.o
libtool: compile:  g++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -Wall -Wextra -Wno-unused-parameter -g -O2 -c img_writer.cpp  -fPIC -DPIC -o .libs/img_writer.o
aff.c: In function &#x27;aff_open&#x27;:
aff.c:276:5: warning: &#x27;__builtin_strncpy&#x27; specified bound depends on the length of the source argument [-Wstringop-truncation]
  276 |     strncpy(image, images[0], strlen(images[0]) + 1);
      |     ^
aff.c:276:31: note: length computed here
  276 |     strncpy(image, images[0], strlen(images[0]) + 1);
      |                               ^~~~~~~~~~~~~~~~~</pre>

jetbrains.jcef-21
<pre>copying path &#x27;/nix/store/48cxrbcrb3bc669skwywaj9cwf3vwi05-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/28cp4jmglwl9srwdqdd0n17b2nz54hwd-thrift-0.23.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0psf559h5cd4f9n3k4fr3i1fnw5601ly-cef-binary-150.0.14&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

jailer
<pre>Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/mysql-connector-java-5.1.5-bin.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/postgresql-42.5.1.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/postgresql-42.5.1.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/jsqlparser-3.2.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/jsqlparser-3.2.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/mariadb-java-client-2.7.3.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/mariadb-java-client-2.7.3.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/flatlaf-3.3.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/flatlaf-3.3.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/liquibase-core-4.27.0.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/liquibase-core-4.27.0.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/istack-commons-runtime-3.0.5.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/istack-commons-runtime-3.0.5.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/commons-lang3-3.14.0.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/commons-lang3-3.14.0.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/jackson-core-2.16.1.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/jackson-core-2.16.1.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/h2-2.2.224.jar
Normalized /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/h2-2.2.224.jar
stripping java archive /nix/store/vzmmhbn5nz7k9r1h2vpj87ldxm01dlz7-jailer-17.2.1/share/java/lib/opencsv-5.9.jar</pre>

---

Error logs: `aarch64-darwin`

jogl
<pre>generate.java:

BUILD FAILED
/nix/var/nix/builds/nix-62604-417801211/gluegen/make/build.xml:1105: The following error occurred while executing this line:
/nix/var/nix/builds/nix-62604-417801211/gluegen/make/build.xml:751: The following error occurred while executing this line:
/nix/var/nix/builds/nix-62604-417801211/gluegen/make/build.xml:710: Problem: failed to create task or type antlr
Cause: the class org.apache.tools.ant.taskdefs.optional.ANTLR was not found.
        This looks like one of Ant&#x27;s optional components.
Action: Check that the appropriate optional JAR exists in
        -/nix/store/j8s1fw7n5q77l075dbdb7jx4vl2ix3p8-ant-1.10.18/share/ant/lib
        -/var/empty/.ant/lib
        -a directory added on the command line with the -lib argument

Do not panic, this is a common problem.
The commonest cause is a missing JAR.

This is not a bug; it is a configuration problem

Total time: 3 seconds</pre>

textidote
<pre>download-deps:
     [echo] Checking if Bullwinkle is installed
     [echo] Checking if Language Tool is installed
     [echo] Checking if json-lif is installed

compile:
    [mkdir] Created dir: /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/Source/Core/bin
    [javac] Compiling 37 source files to /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/Source/Core/bin
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 6
    [javac] warning: [options] source value 6 is obsolete and will be removed in a future release
    [javac] warning: [options] target value 1.6 is obsolete and will be removed in a future release
    [javac] warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
    [javac] 4 warnings
    [javac] Creating empty /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/Source/Core/bin/ca/uqac/lif/textidote/package-info.class
    [javac] Creating empty /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/Source/Core/bin/ca/uqac/lif/textidote/cleaning/markdown/package-info.class
     [copy] Copying 4 files to /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/Source/Core/bin

jar:
   [tstamp] Honouring environment variable SOURCE_DATE_EPOCH which has been set to 315532800
      [jar] Building jar: /nix/var/nix/builds/nix-70346-637963639/textidote-populated-src-0.8.3/textidote.jar</pre>

sleuthkit
<pre>/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c -o sqlite_hdb.lo sqlite_hdb.cpp
libtool: compile:  clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c nsrl.c  -fno-common -DPIC -o .libs/nsrl.o
libtool: compile:  clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c sqlite_hdb.cpp  -fno-common -DPIC -o .libs/sqlite_hdb.o
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c -o binsrch_index.lo binsrch_index.cpp
libtool: compile:  clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c binsrch_index.cpp  -fno-common -DPIC -o .libs/binsrch_index.o
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c -o tsk_hashdb.lo tsk_hashdb.c
libtool: compile:  clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c tsk_hashdb.c  -fno-common -DPIC -o .libs/tsk_hashdb.o
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c -o hdb_base.lo hdb_base.c
libtool: compile:  clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -g -O2 -c hdb_base.c  -fno-common -DPIC -o .libs/hdb_base.o
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CXX   --mode=link clang++ -std=c++14 -Wall -Wextra -Wno-unused-parameter -g -O2  -D_THREAD_SAFE -pthread -o libtskhashdb.la  encase.lo hashkeeper.lo idxonly.lo md5sum.lo nsrl.lo sqlite_hdb.lo binsrch_index.lo tsk_hashdb.lo hdb_base.lo  -lewf -lz -lafflib -ldl -lstdc++
libtool: link: ar cr .libs/libtskhashdb.a .libs/encase.o .libs/hashkeeper.o .libs/idxonly.o .libs/md5sum.o .libs/nsrl.o .libs/sqlite_hdb.o .libs/binsrch_index.o .libs/tsk_hashdb.o .libs/hdb_base.o
libtool: link: ranlib .libs/libtskhashdb.a
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libtskhashdb.la&quot; &amp;&amp; ln -s &quot;../libtskhashdb.la&quot; &quot;libtskhashdb.la&quot; )
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-65374-619995180/source/tsk/hashdb&#x27;
Making all in auto
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-65374-619995180/source/tsk/auto&#x27;
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -Wmultichar -Wsign-promo -Wno-overloaded-virtual -g -O2 -c -o auto.lo auto.cpp
/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash ../../libtool  --tag=CXX   --mode=compile clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk  -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -Wmultichar -Wsign-promo -Wno-overloaded-virtual -g -O2 -c -o auto_db.lo auto_db.cpp
libtool: compile:  clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -Wmultichar -Wsign-promo -Wno-overloaded-virtual -g -O2 -c auto.cpp  -fno-common -DPIC -o .libs/auto.o
libtool: compile:  clang++ -std=c++14 -DHAVE_CONFIG_H -I. -I../../tsk -I../.. -I./../.. -D_THREAD_SAFE -pthread -Wall -Wextra -Wno-unused-parameter -Wmultichar -Wsign-promo -Wno-overloaded-virtual -g -O2 -c auto_db.cpp  -fno-common -DPIC -o .libs/auto_db.o</pre>

wpcleaner
<pre>copying path &#x27;/nix/store/kdzvxdzawn50kyxa0rwlvx0567wc42lr-0002-dont-build-javadoc.patch&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/54rf7mdq1sd847zraz4wqzybiccw5nri-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/n4bmhchzfxyy8yk6pzpz5m2d9bri367j-0001-fix-script-names-and-remove-getdown.patch&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

validator-nu
<pre>    [javac] /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/mod/xsd-datatype/src/main/com/thaiopensource/datatype/xsd/FloatDatatype.java:14: warning: [removal] Float(String) in Float has been deprecated and marked for removal
    [javac]     return new Float(str);
    [javac]            ^
    [javac] Note: /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/mod/xsd-datatype/src/main/com/thaiopensource/datatype/xsd/DatatypeLibraryImpl.java uses unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 12 warnings

mod.validate.compile-main:
    [mkdir] Created dir: /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/build/mod/validate/classes/main
    [javac] Compiling 41 source files to /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/build/mod/validate/classes/main
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 8
    [javac] warning: [options] source value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] target value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
    [javac] Note: /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/mod/validate/src/main/com/thaiopensource/validate/auto/AutoSchemaReceiver.java uses unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 4 warnings

mod.rng-parse.gen:
    [mkdir] Created dir: /nix/var/nix/builds/nix-73368-49785009/source/jing-trang/build/mod/rng-parse/gensrc/main/com/thaiopensource/relaxng/parse/compact</pre>
