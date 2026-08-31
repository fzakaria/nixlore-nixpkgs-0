From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] gradle: set to gradle_9
Date: Mon, 31 Aug 2026 15:12:30 +0000
Message-ID: <558158.c5480356474@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158#issuecomment-5480356474
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558158`
Commit: `51aa4fdd72d7b3a8b925f486c92951d7fca43c63`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju

  :white_check_mark: 15 packages built:

- fastddsgen
- freerouting
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- groovy-language-server
- jextract
- kotlin-language-server
- mindustry-server
- nixpkgs-manual

---

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_mac_arm_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/nix/var/nix/builds/nix-17385-2877246704/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_mac_arm_64&#x27; (registered in script &#x27;buildGdis.gradle&#x27;).
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 3m 39s
3 actionable tasks: 3 executed</pre>

ghidra-extensions.kaiju
<pre>
* What went wrong:
Could not compile build file &#x27;/nix/var/nix/builds/nix-17385-2877246705/source/build.gradle&#x27;.
&gt; startup failed:
  build file &#x27;/nix/var/nix/builds/nix-17385-2877246705/source/build.gradle&#x27;: 101: unable to resolve class org.gradle.util.VersionNumber
   @ line 101, column 1.
     import org.gradle.util.VersionNumber
     ^

  1 error

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 1m 45s
4 actionable tasks: 4 executed</pre>
