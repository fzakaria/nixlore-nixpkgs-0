From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Wed, 16 Sep 2026 04:27:39 +0000
Message-ID: <563623.c5692035546@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5692035546
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563623`
Commit: `28999748c5199e4a23af677a5750dc41c2e64dc0`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- ghidra-bin
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.reva
- ghidra-extensions.kaiju

  ✅ 11 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidralib
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools

---

Error logs: `x86_64-linux`

ghidra-extensions.ghidra-delinker-extension
<pre>  /build/source/src/main/java/ghidra/app/util/exporter/CoffRelocatableObjectExporter.java:84: error: CoffRelocatableObjectExporter is not abstract and does not override abstract method canExportDomainObject(Class&lt;? extends DomainObject&gt;) in Exporter
  public class CoffRelocatableObjectExporter extends Exporter {
         ^
  /build/source/src/main/java/ghidra/app/util/exporter/ElfRelocatableObjectExporter.java:94: error: ElfRelocatableObjectExporter is not abstract and does not override abstract method canExportDomainObject(Class&lt;? extends DomainObject&gt;) in Exporter
  public class ElfRelocatableObjectExporter extends Exporter {
         ^
  2 errors

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 47s
3 actionable tasks: 3 executed</pre>

ghidra-extensions.reva
<pre>* What went wrong:
Execution failed for task &#x27;:compileJava&#x27;.
&gt; Compilation failed; see the compiler output below.
  /build/source/src/main/java/reva/revaExporter.java:33: error: revaExporter is not abstract and does not override abstract method canExportDomainObject(Class&lt;? extends DomainObject&gt;) in Exporter
  public class revaExporter extends Exporter {
         ^
  1 error

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 45s
2 actionable tasks: 2 executed</pre>

ghidra-extensions.kaiju
<pre>                      Program program = apiProject.importProgramFast(apiPath.toFile());
                                                  ^
  /build/source/src/main/java/kaiju/tools/ooanalyzer/OOAnalyzer.java:1649: warning: [removal] demangle(java.lang.String,ghidra.app.util.demangler.DemanglerOptions) in ghidra.app.util.demangler.Demangler has been deprecated and marked for removal
        DemangledObject demangledObj = demangler.demangle(mangledName, demanglerOpts);
                                                ^
  1 error
  2 warnings

* Try:
&gt; Check your code and dependencies to fix the compilation error(s)
&gt; Run with --scan to get full insights.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 6s
6 actionable tasks: 6 executed</pre>
