From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] gradle: set to gradle_9
Date: Mon, 31 Aug 2026 06:41:51 +0000
Message-ID: <558158.c5474729682@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158#issuecomment-5474729682
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558158`
Commit: `9c073df859ea573d0e1264789b56ee381797c857`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ghidra-extensions.kaiju
- mindustry
- mindustry-wayland

  :white_check_mark: 15 packages built:

- fastddsgen
- freerouting
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- groovy-language-server
- jextract
- kotlin-language-server
- mindustry-server

---

Error logs: `x86_64-linux`

ghidra-extensions.kaiju
<pre>
* What went wrong:
Could not compile build file &#x27;/build/source/build.gradle&#x27;.
&gt; startup failed:
  build file &#x27;/build/source/build.gradle&#x27;: 101: unable to resolve class org.gradle.util.VersionNumber
   @ line 101, column 1.
     import org.gradle.util.VersionNumber
     ^

  1 error

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 1m 13s
4 actionable tasks: 4 executed</pre>

mindustry
<pre>	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
	at java.base/java.lang.Thread.run(Thread.java:840)

&gt; Task :arc-core:jnigenBuildLinux_x86_64 FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:arc-core:jnigenBuildLinux_x86_64&#x27; (registered in build file &#x27;arc-core/build.gradle&#x27;).
&gt; Failed to Link

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 21s
5 actionable tasks: 4 executed, 1 up-to-date</pre>

mindustry-wayland
<pre>	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
	at java.base/java.lang.Thread.run(Thread.java:840)

&gt; Task :arc-core:jnigenBuildLinux_x86_64 FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task &#x27;:arc-core:jnigenBuildLinux_x86_64&#x27; (registered in build file &#x27;arc-core/build.gradle&#x27;).
&gt; Failed to Link

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 22s
5 actionable tasks: 4 executed, 1 up-to-date</pre>
