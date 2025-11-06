From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: run nixDowloadDeps without configuration cache
Date: Thu, 06 Nov 2025 20:50:50 +0000
Message-ID: <455979.c3499343447@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979#issuecomment-3499343447
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455979`
Commit: `161bb175c3768253301b072d9c37025bf6f21f60`

---
### `aarch64-linux`

  :fast_forward: 21 packages marked as broken and skipped:

- anyk
- conduktor
- corretto11
- corretto11.debug
- corretto17
- corretto17.debug
- corretto21
- corretto21.debug
- fastddsgen
- ganttproject-bin
- gradle_7
- javaPackages.compiler.corretto11
- javaPackages.compiler.corretto11.debug
- javaPackages.compiler.corretto17
- javaPackages.compiler.corretto17.debug
- javaPackages.compiler.corretto21
- javaPackages.compiler.corretto21.debug
- javaPackages.openjfx17
- openjfx
- openjfx17
- scenic-view

  :x: 66 packages failed to build:

- apkeditor
- apkleaks
- apkleaks.dist
- atlauncher
- bluej
- collabora-online
- ghidra-extensions.gnudisassembler
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gotenberg
- gotenberg.hyphen
- greenfoot
- gscan2pdf
- gscan2pdf.man
- jabref
- jadx
- jetuml
- jextract
- jextract-21
- keyboard-layout-editor
- keyguard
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
- mcaselector
- minion
- moneydance
- ns-usbloader
- paperwork
- paperwork.dist
- pattypan
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- quark-goldleaf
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
- tests.pkgs-lib
- tower-pixel-dungeon
- unoconv
- velocity

  :white_check_mark: 56 packages built:

- alda
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- bandcamp-collection-downloader
- batik
- cie-middleware-linux
- coulomb
- crossfire-gridarta
- crossfire-jxclient
- ed-odyssey-materials-helper
- experienced-pixel-dungeon
- fdroidserver
- fdroidserver.dist
- freeipa
- freenet
- freeplane
- freerouting
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- gpx-animator
- gradle (gradle_8)
- gradle-dependency-tree-diff
- gradle_9
- java-hamcrest
- openjfx21 (javaPackages.openjfx21)
- openjfx23 (javaPackages.openjfx23)
- json2cdn
- key
- keyspersecond
- kotlin-language-server
- libeufin
- marytts
- mindustry-server
- mucommander
- nextflow
- nf-test
- olvid
- openjfx25
- pakku
- pdfchain
- pdftk
- pdftowrite
- pdftowrite.dist
- pkl
- processing
- rat-king-adventure
- rhino
- rkpd2

---

Error logs: `aarch64-linux`

apkeditor
<pre>https://github.com/REAndroid/APKEditor
Android binary resource files editor
Commands:
  d | decode      Decodes android resources binary to readable json/xml/raw.
  b | build       Builds android binary from json/xml/raw.
  m | merge       Merges split apk files from directory or compressed apk files
                  like XAPK, APKM, APKS ...
  x | refactor    Refactors obfuscated resource names
  p | protect     Protects/Obfuscates apk resource files. Using unique
                  obfuscation techniques.
  info            Prints information of apk.
Other options:
  -h | -help      Displays this help and exit
  -v | -version   Displays version information and exit

To get help about each command run with:
&lt;command&gt; -h

Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>

atlauncher
<pre>   &gt; Could not create task of type &#x27;Launch4jLibraryTask&#x27;.
      &gt; Could not resolve all files for configuration &#x27;:launch4jBin&#x27;.
         &gt; Could not find launch4j-3.50-workdir-linux.jar (net.sf.launch4j:launch4j:3.50).
           Searched in the following locations:
               https://repo.maven.apache.org/maven2/net/sf/launch4j/launch4j/3.50/launch4j-3.50-workdir-linux.jar

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.
==============================================================================

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 32s</pre>

gscan2pdf
<pre>
t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t ....................................
t/99_pod.t .................................... 1/28

t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/1601_import_DjVu.t                        (Wstat: 65280 (exited 255) Tests: 12 Failed: 1)
  Failed test:  12
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 11 tests but ran 12.
t/241_threshold.t                           (Wstat: 256 (exited 1) Tests: 4 Failed: 1)
  Failed test:  4
  Non-zero exit status: 1
Files=244, Tests=1187, 1237 wallclock secs ( 0.83 usr  0.82 sys + 173.11 cusr 116.25 csys = 291.01 CPU)
Result: FAIL
Failed 2/244 test programs. 2/1187 subtests failed.
make: *** [Makefile:940: test_dynamic] Error 255</pre>

jextract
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

BUILD FAILED in 15s
7 actionable tasks: 1 executed, 6 up-to-date</pre>

jextract-21
<pre>#   https://bugreport.java.com/bugreport/crash.jsp
#
Aborted (core dumped)

&gt; Task :verify FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:verify&#x27;.
&gt; Process &#x27;command &#x27;/build/source/build/jextract/bin/jextract&#x27;&#x27; finished with non-zero exit value 134

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 16s
7 actionable tasks: 1 executed, 6 up-to-date</pre>

shattered-pixel-dungeon
<pre>[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 1m 22s
13 actionable tasks: 13 executed
buildPhase completed in 1 minutes 23 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/nycjhharibga9v3a7ykfr0g3wz9rnmrs-shattered-pixel-dungeon.desktop/share/applications/shattered-pixel-dungeon.desktop&#x27; into &#x27;/nix/store/z7g9w2qj93prh9s0rmax8f90a8738xac-shattered-pixel-dungeon-3.2.5/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/z7g9w2qj93prh9s0rmax8f90a8738xac-shattered-pixel-dungeon-3.2.5
checking for references to /build/ in /nix/store/z7g9w2qj93prh9s0rmax8f90a8738xac-shattered-pixel-dungeon-3.2.5...
patching script interpreter paths in /nix/store/z7g9w2qj93prh9s0rmax8f90a8738xac-shattered-pixel-dungeon-3.2.5
stripping (with command strip and flags -S -p) in  /nix/store/z7g9w2qj93prh9s0rmax8f90a8738xac-shattered-pixel-dungeon-3.2.5/bin</pre>

shorter-pixel-dungeon
<pre>[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 1m 18s
13 actionable tasks: 13 executed
buildPhase completed in 1 minutes 18 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/z70a44a2fbf38jddksjrkfps6lddv76b-shorter-pixel-dungeon.desktop/share/applications/shorter-pixel-dungeon.desktop&#x27; into &#x27;/nix/store/cfgx5mqv3dzpz5wvsqnsay3y0wvdai66-shorter-pixel-dungeon-1.5.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/cfgx5mqv3dzpz5wvsqnsay3y0wvdai66-shorter-pixel-dungeon-1.5.0
checking for references to /build/ in /nix/store/cfgx5mqv3dzpz5wvsqnsay3y0wvdai66-shorter-pixel-dungeon-1.5.0...
patching script interpreter paths in /nix/store/cfgx5mqv3dzpz5wvsqnsay3y0wvdai66-shorter-pixel-dungeon-1.5.0
stripping (with command strip and flags -S -p) in  /nix/store/cfgx5mqv3dzpz5wvsqnsay3y0wvdai66-shorter-pixel-dungeon-1.5.0/bin</pre>

stirling-pdf
<pre>
[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 1m 52s
20 actionable tasks: 11 executed, 9 up-to-date
checkPhase completed in 1 minutes 54 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/sjx9wk6r33p0mry78ccn0nbxhdi6kjz3-stirling-pdf-1.3.2
checking for references to /build/ in /nix/store/sjx9wk6r33p0mry78ccn0nbxhdi6kjz3-stirling-pdf-1.3.2...
patching script interpreter paths in /nix/store/sjx9wk6r33p0mry78ccn0nbxhdi6kjz3-stirling-pdf-1.3.2
stripping (with command strip and flags -S -p) in  /nix/store/sjx9wk6r33p0mry78ccn0nbxhdi6kjz3-stirling-pdf-1.3.2/bin</pre>

structurizr-cli
<pre>buildPhase completed in 1 minutes 0 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28
shrinking /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28/bin/structurizr-cli
checking for references to /build/ in /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28...
patching script interpreter paths in /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28
stripping (with command strip and flags -S -p) in  /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28/lib /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 2025.05.28 in the output of the command /nix/store/0f8z9a81rcpcn22gnjz8caq9xsh713dq-structurizr-cli-2025.05.28/bin/structurizr-cli version
structurizr-cli: 2025.05.28
structurizr-java: 4.1.0
Java: 21.0.9/N/A ({{storeDir}}/lib/openjdk)
OS: Linux 6.16.4 (aarch64)
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>

summoning-pixel-dungeon
<pre>[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 50s
14 actionable tasks: 14 executed
buildPhase completed in 52 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/gmwvr4q461j27g2zamm69m9hx918a86m-summoning-pixel-dungeon.desktop/share/applications/summoning-pixel-dungeon.desktop&#x27; into &#x27;/nix/store/sb51p63wc7s36vh3ih9k8cf0dnswxwrm-summoning-pixel-dungeon-1.2.5a/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/sb51p63wc7s36vh3ih9k8cf0dnswxwrm-summoning-pixel-dungeon-1.2.5a
checking for references to /build/ in /nix/store/sb51p63wc7s36vh3ih9k8cf0dnswxwrm-summoning-pixel-dungeon-1.2.5a...
patching script interpreter paths in /nix/store/sb51p63wc7s36vh3ih9k8cf0dnswxwrm-summoning-pixel-dungeon-1.2.5a
stripping (with command strip and flags -S -p) in  /nix/store/sb51p63wc7s36vh3ih9k8cf0dnswxwrm-summoning-pixel-dungeon-1.2.5a/bin</pre>

tower-pixel-dungeon
<pre>[Incubating] Problems report is available at: file:///build/source/pixel-towers-master/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 1m 18s
7 actionable tasks: 7 executed
buildPhase completed in 1 minutes 19 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/3329bamfxd5wwk2jq6vlvrrilhviy9fd-tower-pixel-dungeon.desktop/share/applications/tower-pixel-dungeon.desktop&#x27; into &#x27;/nix/store/15dpc2y362ryh4y23vrdkwzb0xvvjyid-tower-pixel-dungeon-1.0.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/15dpc2y362ryh4y23vrdkwzb0xvvjyid-tower-pixel-dungeon-1.0.0
checking for references to /build/ in /nix/store/15dpc2y362ryh4y23vrdkwzb0xvvjyid-tower-pixel-dungeon-1.0.0...
patching script interpreter paths in /nix/store/15dpc2y362ryh4y23vrdkwzb0xvvjyid-tower-pixel-dungeon-1.0.0
stripping (with command strip and flags -S -p) in  /nix/store/15dpc2y362ryh4y23vrdkwzb0xvvjyid-tower-pixel-dungeon-1.0.0/bin</pre>
