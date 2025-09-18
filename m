From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 17:52:17 +0000
Message-ID: <444049.c3308804684@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3308804684
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444049`
Commit: `e4103fe989d71323494ccb1558a65b32c91ccb0e`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- graalvmPackages.graalvm-ce-musl
- mvnd

  :white_check_mark: 23 packages built:

- babashka
- babashka-unwrapped
- bbin
- certificate-ripper
- clj-kondo
- cljfmt
- cljstyle
- clojure-lsp
- cq
- dapl-native
- dbqn-native
- graalvmPackages.graalvm-ce
- jet
- keylight-cli
- neil
- scala-update
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva
- yamlscript
- zprint

---

Error logs: `aarch64-linux`

graalvmPackages.graalvm-ce-musl
<pre>Finished generating 'helloworld' in 1m 19s.
Hello World
Ahead-Of-Time compilation with --static and --libc=musl
Warning: The option '-H:-CheckToolchain' is experimental and must be enabled via '-H:+UnlockExperimentalVMOptions' in the future.
Warning: Please re-evaluate whether any experimental option is required, and either remove or unlock it. The build output lists all active experimental options, including where they come from and possible alternatives. If you think an experimental option should be considered as stable, please file an issue.
Warning: Environment variable 'LOCALE_ARCHIVE' is undefined and therefore not available during image build-time.
========================================================================================================================
GraalVM Native Image: Generating 'helloworld' (static executable)...
========================================================================================================================
For detailed information and explanations on the build output, visit:
https://github.com/oracle/graal/blob/master/docs/reference-manual/native-image/BuildOutput.md
------------------------------------------------------------------------------------------------------------------------

[1/8] Initializing...                                                                                    (0.0s @ 0.10GB)
Error: Default native-compiler executable 'x86_64-linux-musl-gcc' not found via environment variable PATH
Error: To prevent native-toolchain checking provide command-line option -H:-CheckToolchain
------------------------------------------------------------------------------------------------------------------------
                        0.4s (6.2% of total time) in 7 GCs | Peak RSS: 644.37MB | CPU load: 1.42
========================================================================================================================
Failed generating 'helloworld' after 5.2s.</pre>

mvnd
<pre>[INFO] Maven Daemon - Helper Agent ........................ SKIPPED
[INFO] Maven Daemon - Common .............................. SKIPPED
[INFO] Maven Daemon - Logging ............................. SKIPPED
[INFO] Maven Daemon - Client .............................. SKIPPED
[INFO] Maven Daemon - Daemon .............................. SKIPPED
[INFO] Maven Daemon - Distribution ........................ SKIPPED
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  2.016 s
[INFO] Finished at: 2025-09-18T17:47:23Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.codehaus.gmavenplus:gmavenplus-plugin:4.2.0:execute (set-platform-properties) on project mvnd: Error occurred while calling a method on a Groovy class from classpath.: InvocationTargetException: BUG! exception in phase 'semantic analysis' in source unit 'Script1.groovy' Unsupported class file major version 69 -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
</pre>
