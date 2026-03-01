From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jadx: 1.5.0 -> 1.5.3
Date: Sun, 01 Mar 2026 12:31:12 +0000
Message-ID: <495299.c3979872567@nixpkgs.nixlore.dev>
In-Reply-To: <495299@nixpkgs.nixlore.dev>
References: <495299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495299#issuecomment-3979872567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495299`
Commit: `9a03d2a1acabee5e4384e5e637a954f43865b1b5`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apkleaks
- apkleaks.dist
- jadx

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- apkleaks
- apkleaks.dist
- jadx

---

Error logs: `x86_64-darwin`

jadx
<pre>2026-03-01T12:26:45.892+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=6022dc00-2f24-47e1-9c2e-7b0f0d340da0,javaHome=/nix/store/vachgvpajwd0cm81nqzmiwbqycqgnh6p-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-7585-1096411177/tmp.A6qNoDwqFc/daemon,pid=7693,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-7585-1096411177/tmp.8PcJ7hLkN5/keystore,-Djavax.net.ssl.trustStorePassword=YN6E7B2CP3GIFZV7,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2026-03-01T12:26:45.894+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [f8320e68-f7bf-49c6-915e-db98ab76b0bb port:50647, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=6022dc00-2f24-47e1-9c2e-7b0f0d340da0,javaHome=/nix/store/vachgvpajwd0cm81nqzmiwbqycqgnh6p-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-7585-1096411177/tmp.A6qNoDwqFc/daemon,pid=7693,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-7585-1096411177/tmp.8PcJ7hLkN5/keystore,-Djavax.net.ssl.trustStorePassword=YN6E7B2CP3GIFZV7,-Duser.country=DE,-Duser.language=en,-Duser.variant]
2026-03-01T12:26:45.898+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-01T12:26:45.901+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-01T12:26:45.901+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-01T12:26:45.904+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-03-01T12:26:45.904+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-03-01T12:26:45.906+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-03-01T12:26:45.906+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-03-01T12:26:45.907+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-03-01T12:26:45.917+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-03-01T12:26:45.920+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-03-01T12:26:45.920+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---

Error logs: `aarch64-darwin`

jadx
<pre>
* Where:
Settings file &#x27;/nix/var/nix/builds/nix-73089-3662983588/source/settings.gradle.kts&#x27; line: 1

* What went wrong:
Plugin [id: &#x27;org.gradle.toolchains.foojay-resolver-convention&#x27;, version: &#x27;0.8.0&#x27;] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.gradle.toolchains.foojay-resolver-convention:org.gradle.toolchains.foojay-resolver-convention.gradle.plugin:0.8.0&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 6s</pre>
