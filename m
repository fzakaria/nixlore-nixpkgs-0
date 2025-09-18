From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 16:24:28 +0000
Message-ID: <444049.c3308411366@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3308411366
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444049`
Commit: `278f76b99dd7ec75ed97783388dc14230c08fb0e`

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- babashka
- babashka-unwrapped
- bbin
- cljstyle
- clojure-lsp
- graalvmPackages.graalvm-ce-musl
- keylight-cli
- mvnd
- neil
- tests.writers.bin.babashka
- tests.writers.simple.babashka
- tests.writers.wrapping.babashka
- tests.writers.wrapping.babashka-bin
- vscode-extensions.betterthantomorrow.calva

  :white_check_mark: 11 packages built:

- certificate-ripper
- clj-kondo
- cljfmt
- cq
- dapl-native
- dbqn-native
- graalvmPackages.graalvm-ce
- jet
- scala-update
- yamlscript
- zprint

---

Error logs: `aarch64-linux`

babashka-unwrapped
<pre> 6 experimental option(s) unlocked:
 - '-H:Name' (alternative API option(s): -o bb; origin(s): command line)
 - '-H:+JNI' (origin(s): 'META-INF/native-image/babashka/babashka/native-image.properties' in 'file:///nix/store/hnxrn213mhvda3d84m7a17a4i6dp69wx-babashka-1.12.207-standalone.jar')
 - '-H:ServiceLoaderFeatureExcludeServices' (origin(s): 'META-INF/native-image/babashka/babashka/native-image.properties' in 'file:///nix/store/hnxrn213mhvda3d84m7a17a4i6dp69wx-babashka-1.12.207-standalone.jar')
 - '-H:Log' (origin(s): 'META-INF/native-image/babashka/babashka/native-image.properties' in 'file:///nix/store/hnxrn213mhvda3d84m7a17a4i6dp69wx-babashka-1.12.207-standalone.jar')
 - '-H:IncludeResources': Use a resource-config.json in your META-INF/native-image/<groupID>/<artifactID> directory instead. (origin(s): 'META-INF/native-image/babashka/babashka/native-image.properties' in 'file:///nix/store/hnxrn213mhvda3d84m7a17a4i6dp69wx-babashka-1.12.207-standalone.jar')
 - '-H:PageSize' (origin(s): command line)
------------------------------------------------------------------------------------------------------------------------
Build resources:
 - 5.73GB of memory (22.8% of system memory, set via '-Xmx6g')
 - 10 thread(s) (100.0% of 10 available processor(s), determined at start)
# Printing compilation-target information to: /build/reports/target_info_20250918_160815.txt
The Native Image build process ran out of memory.
Please make sure your build system has more memory available.
com.oracle.svm.driver.NativeImage$NativeImageError
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.showError(NativeImage.java:2514)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.build(NativeImage.java:2105)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:2048)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.main(NativeImage.java:2030)
	at java.base@25/java.lang.invoke.LambdaForm$DMH/sa346b79c.invokeStaticInit(LambdaForm$DMH)</pre>

cljstyle
<pre> - '-H:Name' (alternative API option(s): -o cljstyle; origin(s): command line)
 - '-H:PageSize' (origin(s): command line)
------------------------------------------------------------------------------------------------------------------------
Build resources:
 - 5.73GB of memory (22.8% of system memory, set via '-Xmx6g')
 - 10 thread(s) (100.0% of 10 available processor(s), determined at start)
[2/8] Performing analysis...  [*****]                                                                  (207.1s @ 1.35GB)
    8,725 types,   8,892 fields, and  34,468 methods found reachable
    1,590 types,      39 fields, and     723 methods registered for reflection
       62 types,      63 fields, and      55 methods registered for JNI access
        0 downcalls and 0 upcalls registered for foreign access
        4 native libraries: dl, pthread, rt, z
The Native Image build process ran out of memory.
Please make sure your build system has more memory available.
com.oracle.svm.driver.NativeImage$NativeImageError
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.showError(NativeImage.java:2514)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.build(NativeImage.java:2105)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:2048)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.main(NativeImage.java:2030)
	at java.base@25/java.lang.invoke.LambdaForm$DMH/sa346b79c.invokeStaticInit(LambdaForm$DMH)</pre>

clojure-lsp
<pre> - '-H:Name' (alternative API option(s): -o clojure-lsp; origin(s): command line)
 - '-H:ServiceLoaderFeatureExcludeServices' (origin(s): 'META-INF/native-image/clojure-lsp/clojure-lsp/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar', 'META-INF/native-image/clj-easy/stub/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar')
 - '-H:+InlineBeforeAnalysis' (origin(s): 'META-INF/native-image/clj-easy/stub/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar')
 - '-H:Log' (origin(s): 'META-INF/native-image/clj-kondo/clj-kondo/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar')
 - '-H:-CheckToolchain' (origin(s): 'META-INF/native-image/clj-easy/stub/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar')
 - '-H:IncludeResources': Use a resource-config.json in your META-INF/native-image/<groupID>/<artifactID> directory instead. (origin(s): 'META-INF/native-image/clojure-lsp/clojure-lsp/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar', 'META-INF/native-image/clj-easy/stub/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar', 'META-INF/native-image/clj-kondo/clj-kondo/native-image.properties' in 'file:///nix/store/sxpym398b1c5a9m6vagaa27fp5hpddk9-clojure-lsp-standalone.jar')
 - '-H:PageSize' (origin(s): command line)
------------------------------------------------------------------------------------------------------------------------
Build resources:
 - 5.73GB of memory (22.8% of system memory, set via '-Xmx6g')
 - 10 thread(s) (100.0% of 10 available processor(s), determined at start)
# Printing compilation-target information to: /build/reports/target_info_20250918_160838.txt
The Native Image build process ran out of memory.
Please make sure your build system has more memory available.
com.oracle.svm.driver.NativeImage$NativeImageError
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.showError(NativeImage.java:2514)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.build(NativeImage.java:2105)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:2048)
	at org.graalvm.nativeimage.driver/com.oracle.svm.driver.NativeImage.main(NativeImage.java:2030)
	at java.base@25/java.lang.invoke.LambdaForm$DMH/sa346b79c.invokeStaticInit(LambdaForm$DMH)</pre>

graalvmPackages.graalvm-ce-musl
<pre> /build/helloworld (executable)
========================================================================================================================
Finished generating 'helloworld' in 43.0s.
Hello World
Ahead-Of-Time compilation with --static and --libc=musl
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
                        0.2s (5.0% of total time) in 8 GCs | Peak RSS: 645.63MB | CPU load: 3.35
========================================================================================================================
Failed generating 'helloworld' after 2.6s.</pre>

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
[INFO] Total time:  28.712 s
[INFO] Finished at: 2025-09-18T16:14:09Z
[INFO] ------------------------------------------------------------------------
[ERROR] Failed to execute goal org.codehaus.gmavenplus:gmavenplus-plugin:4.2.0:execute (set-platform-properties) on project mvnd: Error occurred while calling a method on a Groovy class from classpath.: InvocationTargetException: BUG! exception in phase 'semantic analysis' in source unit 'Script1.groovy' Unsupported class file major version 69 -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoExecutionException
</pre>
