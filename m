From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle_9: 9.4.1 -> 9.5.1
Date: Mon, 01 Jun 2026 08:58:00 +0000
Message-ID: <526567.c4591050131@nixpkgs.nixlore.dev>
In-Reply-To: <526567@nixpkgs.nixlore.dev>
References: <526567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526567#issuecomment-4591050131
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526567`
Commit: [`aba190adbf4f434a5443ca44cef76b4914485646`](https://github.com/NixOS/nixpkgs/commit/aba190adbf4f434a5443ca44cef76b4914485646) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aba190adbf4f434a5443ca44cef76b4914485646..pull/526567/head))
Merge: [`4501b8bc21b6affb1211f126b855ff7cc81d09bd`](https://github.com/NixOS/nixpkgs/commit/4501b8bc21b6affb1211f126b855ff7cc81d09bd)

Logs: https://github.com/lorenzleutgeb/nixpkgs-review-gha/actions/runs/26742235719

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- freeplane
- jabref
- keyguard
- modrinth-app
- modrinth-app-unwrapped
- pkl
- pkl-lsp
- scli
- signal-cli

  :white_check_mark: 5 packages built:

- corretto25 (javaPackages.compiler.corretto25)
- ed-odyssey-materials-helper
- gaiasky
- gradle_9
- gradle_9-unwrapped

---

Error logs: `x86_64-linux`

freeplane
<pre>* Where:
Build file &#x27;/build/source/freeplane_debughelper/build.gradle&#x27; line: 17

* What went wrong:
A problem occurred evaluating project &#x27;:freeplane_debughelper&#x27;.
&gt; Could not get unknown property &#x27;sourceSets&#x27; for project &#x27;:freeplane&#x27; of type org.gradle.api.internal.artifacts.dependencies.DefaultProjectDependency.

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 19s</pre>

jabref
<pre>   &gt; Could not resolve all artifacts for configuration &#x27;classpath&#x27;.
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27;
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27; &gt; org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 &gt; org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 53s</pre>

keyguard
<pre>
- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 56s</pre>

modrinth-app-unwrapped
<pre>       Searched in the following locations:
         - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
       Required by:
           buildscript of root project &#x27;theseus&#x27;
     &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
       Searched in the following locations:
         - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
       Required by:
           buildscript of root project &#x27;theseus&#x27; &gt; com.gradleup.shadow:com.gradleup.shadow.gradle.plugin:9.2.2 &gt; com.gradleup.shadow:shadow-gradle-plugin:9.2.2 &gt; org.jetbrains.kotlin:kotlin-metadata-jvm:2.2.20

  * Try:
  &gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.

  BUILD FAILED in 50s
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

pkl
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 7s</pre>

pkl-lsp
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 9s</pre>

signal-cli
<pre>
* Where:
Build file &#x27;/build/source/buildSrc/build.gradle.kts&#x27; line: 5

* What went wrong:
Plugin [id: &#x27;org.gradle.kotlin.kotlin-dsl&#x27;, version: &#x27;6.5.7&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 48s</pre>

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- freeplane
- jabref
- keyguard
- pkl
- pkl-lsp
- scli
- signal-cli

  :white_check_mark: 4 packages built:

- corretto25 (javaPackages.compiler.corretto25)
- ed-odyssey-materials-helper
- gradle_9
- gradle_9-unwrapped

---

Error logs: `aarch64-linux`

freeplane
<pre>* Where:
Build file &#x27;/build/source/freeplane_debughelper/build.gradle&#x27; line: 17

* What went wrong:
A problem occurred evaluating project &#x27;:freeplane_debughelper&#x27;.
&gt; Could not get unknown property &#x27;sourceSets&#x27; for project &#x27;:freeplane&#x27; of type org.gradle.api.internal.artifacts.dependencies.DefaultProjectDependency.

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 54s</pre>

jabref
<pre>   &gt; Could not resolve all artifacts for configuration &#x27;classpath&#x27;.
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27;
      &gt; Could not find org.jetbrains.kotlin:kotlin-stdlib:2.3.20.
        Searched in the following locations:
          - https://plugins.gradle.org/m2/org/jetbrains/kotlin/kotlin-stdlib/2.3.20/kotlin-stdlib-2.3.20.pom
        Required by:
            buildscript of project &#x27;:build-logic&#x27; &gt; org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.4.2 &gt; org.gradle.kotlin:gradle-kotlin-dsl-plugins:6.4.2

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 50s</pre>

keyguard
<pre>
- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 26s</pre>

pkl
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 54s</pre>

pkl-lsp
<pre>- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.5.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 55s</pre>

signal-cli
<pre>
* Where:
Build file &#x27;/build/source/buildSrc/build.gradle.kts&#x27; line: 5

* What went wrong:
Plugin [id: &#x27;org.gradle.kotlin.kotlin-dsl&#x27;, version: &#x27;6.5.7&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:6.5.7&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 34s</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped
- pkl
- pkl-lsp
- scli
- signal-cli

  :white_check_mark: 2 packages built:

- gradle_9
- gradle_9-unwrapped

---

Error logs: `x86_64-darwin`

modrinth-app-unwrapped
<pre>  2026-06-01T08:20:12.896+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-06-01T08:20:12.908+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-06-01T08:20:12.910+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-06-01T08:20:12.919+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-06-01T08:20:12.922+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-06-01T08:20:12.931+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-06-01T08:20:12.934+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
  2026-06-01T08:20:12.936+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
  2026-06-01T08:20:12.961+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
  2026-06-01T08:20:12.966+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
  2026-06-01T08:20:12.967+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

  * Try:
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

pkl
<pre>2026-06-01T07:59:02.704+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=399d1f57-51b4-4df1-ada2-39ba1c24dcf1,javaHome=/nix/store/jn4hz6h8l8h8skq0wmmlg7ivyzbfq0ml-temurin-bin-21.0.11/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-32139-519321413/tmp.gAGuxfnp1y/daemon,pid=37876,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321413/tmp.KeY9NjNeyA/keystore,-Djavax.net.ssl.trustStorePassword=G7DYDALAHIPQ3YGI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:59:02.706+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [617dd121-31aa-4c05-82c5-89b90d63abb8 port:49252, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=399d1f57-51b4-4df1-ada2-39ba1c24dcf1,javaHome=/nix/store/jn4hz6h8l8h8skq0wmmlg7ivyzbfq0ml-temurin-bin-21.0.11/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-32139-519321413/tmp.gAGuxfnp1y/daemon,pid=37876,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321413/tmp.KeY9NjNeyA/keystore,-Djavax.net.ssl.trustStorePassword=G7DYDALAHIPQ3YGI,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:59:02.725+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:59:02.745+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:59:02.748+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:59:02.767+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:59:02.773+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:59:02.790+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:59:02.794+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T07:59:02.798+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-06-01T07:59:02.872+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-06-01T07:59:02.884+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-06-01T07:59:02.888+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

pkl-lsp
<pre>2026-06-01T07:59:37.851+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [2eb7d29e-2376-428b-ac57-0f6f4939c1d7 port:49278, addresses:[localhost/127.0.0.1]].
2026-06-01T07:59:37.914+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Mon Jun 01 07:59:37 UTC 2026, with address: [2eb7d29e-2376-428b-ac57-0f6f4939c1d7 port:49278, addresses:[localhost/127.0.0.1]]
2026-06-01T07:59:37.915+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [2eb7d29e-2376-428b-ac57-0f6f4939c1d7 port:49278, addresses:[localhost/127.0.0.1]]
2026-06-01T07:59:37.916+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e2ee00b0-4482-4600-89aa-e70a5e486a3f,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-32139-519321415/tmp.ls0BVF1Cty/daemon,pid=39057,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321415/tmp.BGXNW02lTs/keystore,-Djavax.net.ssl.trustStorePassword=5OAKENK7ETSJHYTY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:59:37.919+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [2eb7d29e-2376-428b-ac57-0f6f4939c1d7 port:49278, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e2ee00b0-4482-4600-89aa-e70a5e486a3f,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-32139-519321415/tmp.ls0BVF1Cty/daemon,pid=39057,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321415/tmp.BGXNW02lTs/keystore,-Djavax.net.ssl.trustStorePassword=5OAKENK7ETSJHYTY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:59:37.977+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:59:37.989+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:59:37.993+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:59:38.002+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:59:38.006+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:59:38.019+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:59:38.020+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T07:59:38.022+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

signal-cli
<pre>2026-06-01T08:00:07.522+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [f2bc6260-fb77-4f8c-b0c0-65818e493e2c port:49292, addresses:[localhost/127.0.0.1]].
2026-06-01T08:00:07.587+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Mon Jun 01 08:00:07 UTC 2026, with address: [f2bc6260-fb77-4f8c-b0c0-65818e493e2c port:49292, addresses:[localhost/127.0.0.1]]
2026-06-01T08:00:07.588+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [f2bc6260-fb77-4f8c-b0c0-65818e493e2c port:49292, addresses:[localhost/127.0.0.1]]
2026-06-01T08:00:07.589+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=47780d32-71ac-4310-a4e0-5ed17f3fe540,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-32139-519321417/tmp.XV0AmE8ZsV/daemon,pid=40051,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321417/tmp.r3X7HwzDGo/keystore,-Djavax.net.ssl.trustStorePassword=REE7M324PSID65HV,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T08:00:07.594+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [f2bc6260-fb77-4f8c-b0c0-65818e493e2c port:49292, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=47780d32-71ac-4310-a4e0-5ed17f3fe540,javaHome=/nix/store/z9w1privp4k1qiqyq376q9hxsynwd34l-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-32139-519321417/tmp.XV0AmE8ZsV/daemon,pid=40051,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-32139-519321417/tmp.r3X7HwzDGo/keystore,-Djavax.net.ssl.trustStorePassword=REE7M324PSID65HV,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T08:00:07.615+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T08:00:07.623+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T08:00:07.626+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T08:00:07.633+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T08:00:07.635+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T08:00:07.645+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T08:00:07.652+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T08:00:07.655+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped
- pkl
- pkl-lsp
- scli
- signal-cli

  :white_check_mark: 2 packages built:

- gradle_9
- gradle_9-unwrapped

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>  2026-06-01T08:03:42.328+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-06-01T08:03:42.331+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-06-01T08:03:42.332+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-06-01T08:03:42.333+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-06-01T08:03:42.333+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-06-01T08:03:42.336+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-06-01T08:03:42.336+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
  2026-06-01T08:03:42.337+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
  2026-06-01T08:03:42.341+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
  2026-06-01T08:03:42.341+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
  2026-06-01T08:03:42.341+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

  * Try:
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

pkl
<pre>2026-06-01T07:56:31.555+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [2997801f-312b-4273-acb9-e8fc07695c9c port:49274, addresses:[localhost/127.0.0.1]].
2026-06-01T07:56:31.565+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Mon Jun 01 07:56:31 UTC 2026, with address: [2997801f-312b-4273-acb9-e8fc07695c9c port:49274, addresses:[localhost/127.0.0.1]]
2026-06-01T07:56:31.566+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [2997801f-312b-4273-acb9-e8fc07695c9c port:49274, addresses:[localhost/127.0.0.1]]
2026-06-01T07:56:31.566+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=4181014a-5180-4fb9-9cd6-8308d0725108,javaHome=/nix/store/vp190v935qfwps2qkilrqbrxw6xql2dq-temurin-bin-21.0.11/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-2819-908222711/tmp.JGL5Wvr9gw/daemon,pid=6449,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222711/tmp.2p9ij4uOas/keystore,-Djavax.net.ssl.trustStorePassword=BAHB2QVTEU3BVMDS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:56:31.567+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [2997801f-312b-4273-acb9-e8fc07695c9c port:49274, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=4181014a-5180-4fb9-9cd6-8308d0725108,javaHome=/nix/store/vp190v935qfwps2qkilrqbrxw6xql2dq-temurin-bin-21.0.11/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home,javaVersion=21,javaVendor=Eclipse Adoptium,daemonRegistryDir=/nix/build/nix-2819-908222711/tmp.JGL5Wvr9gw/daemon,pid=6449,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+UseParallelGC,--add-exports,jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports,jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222711/tmp.2p9ij4uOas/keystore,-Djavax.net.ssl.trustStorePassword=BAHB2QVTEU3BVMDS,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:56:31.572+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:56:31.575+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:56:31.576+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:56:31.577+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:56:31.578+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:56:31.582+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:56:31.582+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T07:56:31.583+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

pkl-lsp
<pre>2026-06-01T07:55:54.348+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=784141c5-db4e-4247-821e-43c0631d65c4,javaHome=/nix/store/plvaagmwl42wrcqndy3a69gk4bssyxcv-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-2819-908222709/tmp.r27OkFvHUQ/daemon,pid=4910,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222709/tmp.BXNbu7jIB8/keystore,-Djavax.net.ssl.trustStorePassword=YWZMGN6T4MZSKJ3C,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:55:54.350+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [4687d570-8843-4e8a-8972-bc055b644708 port:49243, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=784141c5-db4e-4247-821e-43c0631d65c4,javaHome=/nix/store/plvaagmwl42wrcqndy3a69gk4bssyxcv-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-2819-908222709/tmp.r27OkFvHUQ/daemon,pid=4910,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222709/tmp.BXNbu7jIB8/keystore,-Djavax.net.ssl.trustStorePassword=YWZMGN6T4MZSKJ3C,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:55:54.357+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:55:54.392+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:55:54.393+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:55:54.395+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:55:54.395+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:55:54.400+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:55:54.401+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T07:55:54.403+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-06-01T07:55:54.415+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-06-01T07:55:54.419+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-06-01T07:55:54.419+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

signal-cli
<pre>2026-06-01T07:55:59.411+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=8acc051d-f101-48a6-b757-c373b14cc61b,javaHome=/nix/store/plvaagmwl42wrcqndy3a69gk4bssyxcv-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-2819-908222710/tmp.zqLoW9xj2p/daemon,pid=5107,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222710/tmp.Cj2hZrdn3J/keystore,-Djavax.net.ssl.trustStorePassword=R5KECVCTTFDLXFU4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:55:59.412+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [18b3a330-c9ce-4fb4-9fe9-2c32a758c5c0 port:49246, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=8acc051d-f101-48a6-b757-c373b14cc61b,javaHome=/nix/store/plvaagmwl42wrcqndy3a69gk4bssyxcv-zulu-ca-jdk-25.0.3/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-2819-908222710/tmp.zqLoW9xj2p/daemon,pid=5107,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-2819-908222710/tmp.Cj2hZrdn3J/keystore,-Djavax.net.ssl.trustStorePassword=R5KECVCTTFDLXFU4,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-01T07:55:59.451+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:55:59.453+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:55:59.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:55:59.471+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-01T07:55:59.472+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-01T07:55:59.476+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-01T07:55:59.477+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-01T07:55:59.482+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-06-01T07:55:59.502+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-06-01T07:55:59.509+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-06-01T07:55:59.509+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
