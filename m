From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (ghidra|ghidra-bin): 12.1.4 -> 12.2; ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31; ghidra-extensions.kaiju: 260309 -> 261023; ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Sat, 24 Oct 2026 09:19:43 +0000
Message-ID: <578183.c6382468753@nixpkgs.nixlore.dev>
In-Reply-To: <578183@nixpkgs.nixlore.dev>
References: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183#issuecomment-6382468753
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578183`
Commit: `054c41cd3c5309f572f5f692870f139b9ecc8eb5`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.reva

  ✅ 10 packages built:

- ghidra-extensions.ghidralib
- ghidra-bin
- ghidra
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.reva

  ✅ 10 packages built:

- ghidra-extensions.ghidralib
- ghidra
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-bin
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.kaiju
- ghidra-extensions.sleighdevtools

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.findcrypt
- ghidra-extensions.lightkeeper
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.reva

  ✅ 9 packages built:

- ghidra-extensions.ghidralib
- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.machinelearning
- ghidra-extensions.sleighdevtools
- ghidra-extensions.ret-sync
- ghidra-extensions.kaiju

---

Error logs: `x86_64-linux`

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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 21s
3 actionable tasks: 3 executed</pre>

ghidra-extensions.findcrypt
<pre>  			       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /build/source/src/main/java/findcrypt/FindCryptAnalyzer.java:90: error: cannot find symbol
  				monitor.checkCanceled();
  				       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /build/source/src/main/java/findcrypt/FindCryptAnalyzer.java:104: warning: [removal] setComment(Address,int,String) in Listing has been deprecated and marked for removal
  						program.getListing().setComment(found_addr, 0, String.format(&quot;Crypt constant %s - %d bytes&quot;,
  						                    ^
  2 errors
  1 warning

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

BUILD FAILED in 4s
1 actionable task: 1 executed</pre>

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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 5s
2 actionable tasks: 2 executed</pre>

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

BUILD FAILED in 5s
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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 8s
2 actionable tasks: 2 executed</pre>

---

Error logs: `aarch64-linux`

ghidra-extensions.findcrypt
<pre>  			       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /build/source/src/main/java/findcrypt/FindCryptAnalyzer.java:90: error: cannot find symbol
  				monitor.checkCanceled();
  				       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /build/source/src/main/java/findcrypt/FindCryptAnalyzer.java:104: warning: [removal] setComment(Address,int,String) in Listing has been deprecated and marked for removal
  						program.getListing().setComment(found_addr, 0, String.format(&quot;Crypt constant %s - %d bytes&quot;,
  						                    ^
  2 errors
  1 warning

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

BUILD FAILED in 5s
1 actionable task: 1 executed</pre>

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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 8s
3 actionable tasks: 3 executed</pre>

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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 9s
2 actionable tasks: 2 executed</pre>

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

BUILD FAILED in 5s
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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 12s
2 actionable tasks: 2 executed</pre>

---

Error logs: `aarch64-darwin`

ghidra-extensions.ghidra-firmware-utils
<pre>    location: variable monitor of type TaskMonitor
  /nix/var/nix/builds/nix-21339-4111595858/source/src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java:107: error: cannot find symbol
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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 15s
2 actionable tasks: 2 executed</pre>

ghidra-extensions.findcrypt
<pre>  			       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /nix/var/nix/builds/nix-21164-1722568763/source/src/main/java/findcrypt/FindCryptAnalyzer.java:90: error: cannot find symbol
  				monitor.checkCanceled();
  				       ^
    symbol:   method checkCanceled()
    location: variable monitor of type TaskMonitor
  /nix/var/nix/builds/nix-21164-1722568763/source/src/main/java/findcrypt/FindCryptAnalyzer.java:104: warning: [removal] setComment(Address,int,String) in Listing has been deprecated and marked for removal
  						program.getListing().setComment(found_addr, 0, String.format(&quot;Crypt constant %s - %d bytes&quot;,
  						                    ^
  2 errors
  1 warning

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

BUILD FAILED in 13s
1 actionable task: 1 executed</pre>

ghidra-extensions.lightkeeper
<pre>[Incubating] Problems report is available at: file:///nix/var/nix/builds/nix-21408-3549399407/source/lightkeeper/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:compileJava&#x27; (registered by plugin class &#x27;org.gradle.api.plugins.JavaBasePlugin&#x27;).
&gt; Compilation failed; see the compiler output below.
  /nix/var/nix/builds/nix-21408-3549399407/source/lightkeeper/src/main/java/lightkeeper/controller/DisassemblyController.java:62: error: cannot find symbol
  		tokens.stream().forEach(t -&gt; t.setHighlight(this.color));
  		                              ^
    symbol:   method setHighlight(GColor)
    location: variable t of type ClangToken
  1 error

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

BUILD FAILED in 14s
1 actionable task: 1 executed</pre>

ghidra-extensions.ghidra-delinker-extension
<pre>  			new Option(OPTION_GROUP_OMF_FORMAT, OPTION_MAX_RECORD_SIZE, DEFAULT_MAX_RECORD_SIZE),
  			^
  /nix/var/nix/builds/nix-21188-3674827012/source/src/main/java/ghidra/app/util/DropDownOption.java:45: error: method does not override or implement a method from a supertype
  	@Override
  	^
  1 error
  18 warnings

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 16s
3 actionable tasks: 3 executed</pre>

ghidra-extensions.reva
<pre>  /nix/var/nix/builds/nix-21550-2434285214/source/src/main/java/reva/revaExporter.java:75: warning: [removal] Option(String,Object) in Option has been deprecated and marked for removal
  		list.add(new Option(&quot;Option name goes here&quot;, &quot;Default option value goes here&quot;));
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

For more on this, please refer to https://docs.gradle.org/9.8.0/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 16s
2 actionable tasks: 2 executed</pre>
