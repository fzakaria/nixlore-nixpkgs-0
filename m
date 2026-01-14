From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: run nixDowloadDeps without configuration cache
Date: Wed, 14 Jan 2026 18:25:02 +0000
Message-ID: <455979.c3750994205@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979#issuecomment-3750994205
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455979`
Commit: `eb2793c8c140e3d22214353e4cf6769752adaaab`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gradle_7
- scenic-view

  :x: 29 packages failed to build:

- collabora-online
- corretto11 (javaPackages.compiler.corretto11)
- corretto11.debug (javaPackages.compiler.corretto11.debug)
- ghidra-extensions.gnudisassembler
- gotenberg
- gotenberg.hyphen
- jextract-21
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- moneydance
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- unoconv

  :white_check_mark: 116 packages built:

- alda
- animeko
- apkeditor
- apkleaks
- apkleaks.dist
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- atlauncher
- autopsy
- bandcamp-collection-downloader
- batik
- bluej
- cie-middleware-linux
- conduktor
- corretto17 (javaPackages.compiler.corretto17)
- corretto17.debug (javaPackages.compiler.corretto17.debug)
- corretto21 (javaPackages.compiler.corretto21)
- corretto21.debug (javaPackages.compiler.corretto21.debug)
- coulomb
- crossfire-gridarta
- crossfire-jxclient
- diffoscope
- diffoscope.dist
- diffoscope.man
- ed-odyssey-materials-helper
- experienced-pixel-dungeon
- fastddsgen
- fdroidserver
- fdroidserver.dist
- freeipa
- freenet
- freeplane
- freerouting
- ganttproject-bin
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gpx-animator
- gradle (gradle_8)
- gradle-dependency-tree-diff
- gradle_9
- greenfoot
- gscan2pdf
- gscan2pdf.man
- hmcl
- jabref
- jadx
- java-hamcrest
- openjfx17 (javaPackages.openjfx17)
- openjfx (javaPackages.openjfx21, openjfx21)
- openjfx25 (javaPackages.openjfx25)
- jetuml
- jextract
- jmeter
- json2cdn
- key
- keyboard-layout-editor
- keyguard
- keyspersecond
- kotlin-language-server
- libeufin
- maptool
- marytts
- mcaselector
- mindustry
- mindustry-server
- mindustry-wayland
- minion
- modrinth-app
- modrinth-app-unwrapped
- mucommander
- nextflow
- nf-test
- ns-usbloader
- olvid
- pakku
- pattypan
- pdfchain
- pdftk
- pdftowrite
- pdftowrite.dist
- pkl
- processing
- quark-goldleaf
- rat-king-adventure
- rhino
- rkpd2
- scenebuilder
- shattered-pixel-dungeon
- shorter-pixel-dungeon
- signaturepdf
- simple-binary-encoding
- simple-binary-encoding.benchmarks
- simple-binary-encoding.samples
- simple-binary-encoding.tool
- slimevr
- slimevr-server
- sportstracker
- stirling-pdf
- structurizr-cli
- summoning-pixel-dungeon
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tower-pixel-dungeon
- vatprism
- velocity

---

Error logs: `x86_64-linux`

corretto11
<pre>FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:installers:linux:universal:tar:executeBuild&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 9m 1s
10 actionable tasks: 10 executed</pre>

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_linux_x86_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/build/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_linux_x86_64&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 3m 51s
3 actionable tasks: 3 executed</pre>

jextract-21
<pre>#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
Aborted (core dumped)

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:verify&#x27;.
&gt; Process &#x27;command &#x27;/build/source/build/jextract/bin/jextract&#x27;&#x27; finished with non-zero exit value 134

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 5s
7 actionable tasks: 1 executed, 6 up-to-date</pre>

libreoffice-collabora
<pre>Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/expertconfig.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/javaclasspath.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/javaparameters.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/languagetools.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/macrosecurity.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/macrosecurity_sl.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/macrosecurity_ts.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/mailmerge.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/online_update.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/opencl.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/serverauthentication.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/testaccount.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/translatetools.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/viewcertificate.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/viewcertificate_c.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/viewcertificate_d.xhp
Error saving file to /build/core/workdir/HelpTarget/simpress/es/text/shared/optionen/viewcertificate_g.xhp
touch: cannot touch &#x27;/build/core/workdir/HelpLinkTarget/simpress/es.done&#x27;: No space left on device
make[1]: *** [/build/core/solenv/gbuild/HelpTarget.mk:324: /build/core/workdir/HelpLinkTarget/simpress/es.done] Error 1
make: *** [Makefile:301: build] Error 2</pre>

libreoffice-fresh-unwrapped
<pre>Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaclasspath.xhp
make[1]: *** [/build/libreoffice-25.8.2.2/solenv/gbuild/HelpTarget.mk:324: /build/libreoffice-25.8.2.2/workdir/HelpLinkTarget/simpress/eo.done] Error 1
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaparameters.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/languagetools.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_sl.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_ts.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/mailmerge.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/online_update.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/opencl.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/serverauthentication.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/testaccount.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/translatetools.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_c.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_d.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_g.xhp
touch: cannot touch &#x27;/build/libreoffice-25.8.2.2/workdir/HelpLinkTarget/simpress/fi.done&#x27;: No space left on device
make[1]: *** [/build/libreoffice-25.8.2.2/solenv/gbuild/HelpTarget.mk:324: /build/libreoffice-25.8.2.2/workdir/HelpLinkTarget/simpress/fi.done] Error 1
make: *** [Makefile:302: build] Error 2</pre>

libreoffice-qt-fresh-unwrapped
<pre>Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/expertconfig.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaclasspath.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaparameters.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/languagetools.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_sl.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_ts.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/mailmerge.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/online_update.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/opencl.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/serverauthentication.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/testaccount.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/translatetools.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_c.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_d.xhp
Error saving file to /build/libreoffice-25.8.2.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_g.xhp
touch: cannot touch &#x27;/build/libreoffice-25.8.2.2/workdir/HelpLinkTarget/simpress/fi.done&#x27;: No space left on device
make[1]: *** [/build/libreoffice-25.8.2.2/solenv/gbuild/HelpTarget.mk:324: /build/libreoffice-25.8.2.2/workdir/HelpLinkTarget/simpress/fi.done] Error 1
make: *** [Makefile:302: build] Error 2</pre>

libreoffice-qt-unwrapped
<pre>Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/javaclasspath.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/javaparameters.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/languagetools.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/macrosecurity.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/macrosecurity_sl.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/macrosecurity_ts.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/mailmerge.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/online_update.xhp
warn:helpcompiler:173812:173812:helpcompiler/source/HelpCompiler.cxx:419: hid=&#x27;.&#x27; with no hid bookmark branches in file: /text/shared/optionen/online_update.xhp for text: Displays the selected folder to store the downloaded files.
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/opencl.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/serverauthentication.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/testaccount.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/translatetools.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/viewcertificate.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/viewcertificate_c.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/viewcertificate_d.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/eo/text/shared/optionen/viewcertificate_g.xhp
touch: cannot touch &#x27;/build/libreoffice-25.2.6.2/workdir/HelpLinkTarget/simpress/eo.done&#x27;: No space left on device
make[1]: *** [/build/libreoffice-25.2.6.2/solenv/gbuild/HelpTarget.mk:324: /build/libreoffice-25.2.6.2/workdir/HelpLinkTarget/simpress/eo.done] Error 1
make: *** [Makefile:302: build] Error 2</pre>

libreoffice-unwrapped
<pre>Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaclasspath.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/javaparameters.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/languagetools.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_sl.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/macrosecurity_ts.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/mailmerge.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/online_update.xhp
warn:helpcompiler:172505:172505:helpcompiler/source/HelpCompiler.cxx:419: hid=&#x27;.&#x27; with no hid bookmark branches in file: /text/shared/optionen/online_update.xhp for text: Näytetään kansio, johon ladattavat tiedostot tallennetaan.
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/opencl.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/serverauthentication.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/testaccount.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/translatetools.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_c.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_d.xhp
Error saving file to /build/libreoffice-25.2.6.2/workdir/HelpTarget/simpress/fi/text/shared/optionen/viewcertificate_g.xhp
touch: cannot touch &#x27;/build/libreoffice-25.2.6.2/workdir/HelpLinkTarget/simpress/fi.done&#x27;: No space left on device
make[1]: *** [/build/libreoffice-25.2.6.2/solenv/gbuild/HelpTarget.mk:324: /build/libreoffice-25.2.6.2/workdir/HelpLinkTarget/simpress/fi.done] Error 1
make: *** [Makefile:302: build] Error 2</pre>
