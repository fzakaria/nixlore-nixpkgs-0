From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: make reproducible
Date: Tue, 03 Nov 2026 13:46:38 +0000
Message-ID: <580430.c6605480649@nixpkgs.nixlore.dev>
In-Reply-To: <580430@nixpkgs.nixlore.dev>
References: <580430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430#issuecomment-6605480649
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580430`
Commit: `2c9110d819da6b4d22a119afe253358af51d7187`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- ghidra-extensions.lightkeeper
- ghidra-extensions.reva
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-delinker-extension

  ✅ 8 packages built:

- ghidra
- ghidra-extensions.kaiju
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.findcrypt
- ghidra-extensions.gnudisassembler
- ghidra-extensions.ghidra-golanganalyzerextension

---

Error logs: `x86_64-linux`

ghidra-extensions.lightkeeper
<pre>[Incubating] Problems report is available at: file:///build/source/lightkeeper/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:compileJava&#x27; (registered by plugin class &#x27;org.gradle.api.plugins.JavaBasePlugin&#x27;).
&gt; Compilation failed; see the compiler output below.
  /build/source/lightkeeper/src/main/java/lightkeeper/controller/DisassemblyController.java:62: error: cannot find symbol
  		tokens.stream().forEach(t -&gt; t.setHighlight(this.color));
  		                              ^
    symbol:   method setHighlight(GColor)
    location: variable t of type ClangToken
  1 error

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

BUILD FAILED in 16s
1 actionable task: 1 executed</pre>

ghidra-extensions.reva
<pre>  /build/source/src/main/java/reva/revaFileSystem.java:72: error: unreported exception IOException; must be caught or declared to be thrown
  			fsih.storeFile(metadata.path, fsih.getFileCount(), false, metadata.size, metadata);
  			              ^
  Note: Some input files use or override a deprecated API.
  Note: Recompile with -Xlint:deprecation for details.
  1 error
  1 warning

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 22s
2 actionable tasks: 2 executed</pre>

ghidra-extensions.ghidra-firmware-utils
<pre>    location: variable monitor of type TaskMonitor
  /build/source/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java:107: error: cannot find symbol
  			monitor.checkCanceled();
  			       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  2 errors

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 18s
2 actionable tasks: 2 executed</pre>

ghidra-extensions.ghidra-delinker-extension
<pre>  			new Option(OPTION_GROUP_OMF_FORMAT, OPTION_MAX_RECORD_SIZE, DEFAULT_MAX_RECORD_SIZE),
  			^
  /build/source/src/main/java/ghidra/app/util/DropDownOption.java:45: error: method does not override or implement a method from a supertype
  	@Override
  	^
  1 error
  18 warnings

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 21s
3 actionable tasks: 3 executed</pre>
