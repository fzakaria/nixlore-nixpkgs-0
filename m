From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorter-pixel-dungeon: 1.5.0 -> 1.7.0
Date: Wed, 10 Dec 2025 01:13:17 +0000
Message-ID: <439668.c3634941406@nixpkgs.nixlore.dev>
In-Reply-To: <439668@nixpkgs.nixlore.dev>
References: <439668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439668#issuecomment-3634941406
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439668`
Commit: [`a15e276d0e4c70dde507cca6cc79eebbd3bd54bc`](https://github.com/NixOS/nixpkgs/commit/a15e276d0e4c70dde507cca6cc79eebbd3bd54bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a15e276d0e4c70dde507cca6cc79eebbd3bd54bc..pull/439668/head))
Merge: [`dad84bb5f14122912d20d51877da6b5d22f353fc`](https://github.com/NixOS/nixpkgs/commit/dad84bb5f14122912d20d51877da6b5d22f353fc)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20083731862

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rkpd2
- shorter-pixel-dungeon

---

Error logs: `x86_64-linux`

shorter-pixel-dungeon
<pre>
- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.beryx.runtime:org.beryx.runtime.gradle.plugin:1.13.1&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 7s</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- rkpd2
- shorter-pixel-dungeon

---

Error logs: `aarch64-linux`

shorter-pixel-dungeon
<pre>
- Gradle Core Plugins (plugin is not in &#x27;org.gradle&#x27; namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact &#x27;org.beryx.runtime:org.beryx.runtime.gradle.plugin:1.13.1&#x27;)
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use &#x27;--warning-mode all&#x27; to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 6s</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rkpd2
- shorter-pixel-dungeon

---

Error logs: `aarch64-darwin`

shorter-pixel-dungeon
<pre>2025-12-10T01:12:43.850+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=dd880ed7-1120-4e5f-a1b6-2efa0aaecaeb,javaHome=/nix/store/zng56j969rl5xnkz5v5c7j9fsxpm7sm1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12761-1138864210/tmp.Ai6Xp8WCcH/daemon,pid=13699,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12761-1138864210/tmp.Awuc1jzLcd/keystore,-Djavax.net.ssl.trustStorePassword=QIXQQKLHQ7NC5WHY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-10T01:12:43.852+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [0a096ca7-cdcf-44f5-afb6-95125564b8eb port:49241, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=dd880ed7-1120-4e5f-a1b6-2efa0aaecaeb,javaHome=/nix/store/zng56j969rl5xnkz5v5c7j9fsxpm7sm1-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-12761-1138864210/tmp.Ai6Xp8WCcH/daemon,pid=13699,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx2048m,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-12761-1138864210/tmp.Awuc1jzLcd/keystore,-Djavax.net.ssl.trustStorePassword=QIXQQKLHQ7NC5WHY,-Duser.country=US,-Duser.language=en,-Duser.variant]
2025-12-10T01:12:43.862+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-10T01:12:43.867+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-10T01:12:43.868+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-10T01:12:43.869+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2025-12-10T01:12:43.870+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2025-12-10T01:12:43.872+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2025-12-10T01:12:43.873+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2025-12-10T01:12:43.875+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2025-12-10T01:12:43.893+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2025-12-10T01:12:43.899+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2025-12-10T01:12:43.900+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
