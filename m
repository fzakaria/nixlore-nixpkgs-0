From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_5: init at 5.14.4
Date: Sat, 02 May 2026 10:22:24 +0000
Message-ID: <496402.c4363582070@nixpkgs.nixlore.dev>
In-Reply-To: <496402@nixpkgs.nixlore.dev>
References: <496402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496402#issuecomment-4363582070
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496402`
Commit: [`27b430f1545fed21bfba37ed5ccb88e2dd9a024e`](https://github.com/NixOS/nixpkgs/commit/27b430f1545fed21bfba37ed5ccb88e2dd9a024e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27b430f1545fed21bfba37ed5ccb88e2dd9a024e..pull/496402/head))
Merge: [`0451570fffae9abe02af316329e5b56abfaea84f`](https://github.com/NixOS/nixpkgs/commit/0451570fffae9abe02af316329e5b56abfaea84f)

Logs: https://github.com/airone01/nixpkgs-review-gha/actions/runs/25249606092

---
### `x86_64-linux`

  :x: 1 package failed to build:

- junit_5

---

Error logs: `x86_64-linux`

junit_5
<pre>* What went wrong:
Execution failed for task &#x27;:junit-vintage-engine:compileTestFixturesGroovy&#x27;.
&gt; Could not resolve all files for configuration &#x27;:junit-vintage-engine:detachedConfiguration1&#x27;.
   &gt; Could not find org.codehaus.groovy:groovy-ant:2.5.23.
     Searched in the following locations:
       - https://repo.maven.apache.org/maven2/org/codehaus/groovy/groovy-ant/2.5.23/groovy-ant-2.5.23.pom
     Required by:
         project :junit-vintage-engine

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 54s
230 actionable tasks: 24 executed, 206 up-to-date

WARNING: 1 build scan custom value was not captured:
 - Maximum custom value value length (100,000) exceeded: Git status</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- junit_5

---

Error logs: `aarch64-linux`

junit_5
<pre>* What went wrong:
Execution failed for task &#x27;:junit-vintage-engine:compileTestFixturesGroovy&#x27;.
&gt; Could not resolve all files for configuration &#x27;:junit-vintage-engine:detachedConfiguration1&#x27;.
   &gt; Could not find org.codehaus.groovy:groovy-ant:2.5.23.
     Searched in the following locations:
       - https://repo.maven.apache.org/maven2/org/codehaus/groovy/groovy-ant/2.5.23/groovy-ant-2.5.23.pom
     Required by:
         project :junit-vintage-engine

* Try:
&gt; If the artifact you are trying to retrieve can be found in the repository but without metadata in &#x27;Maven POM&#x27; format, you need to adjust the &#x27;metadataSources { ... }&#x27; of the repository declaration.
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 46s
230 actionable tasks: 24 executed, 206 up-to-date

WARNING: 1 build scan custom value was not captured:
 - Maximum custom value value length (100,000) exceeded: Git status</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junit_5

---

Error logs: `x86_64-darwin`

junit_5
<pre>2026-05-02T10:19:26.328+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=5d240a09-f753-47f6-bca3-899321e0b77d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-20751-2493988849/tmp.RjYcGeJph3/daemon,pid=32950,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-20751-2493988849/tmp.VCk6sHGMmG/keystore,-Djavax.net.ssl.trustStorePassword=T6VBOYWVIZPN2W4G,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T10:19:26.329+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [730c5ea8-4576-46be-87a7-e3816de96e18 port:49805, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=5d240a09-f753-47f6-bca3-899321e0b77d,javaHome=/nix/store/hsdkr46i8691algw7imkj9248bkkz1pi-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-20751-2493988849/tmp.RjYcGeJph3/daemon,pid=32950,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-20751-2493988849/tmp.VCk6sHGMmG/keystore,-Djavax.net.ssl.trustStorePassword=T6VBOYWVIZPN2W4G,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T10:19:26.340+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T10:19:26.346+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T10:19:26.348+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T10:19:26.353+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T10:19:26.354+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T10:19:26.358+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T10:19:26.362+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T10:19:26.364+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T10:19:26.387+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T10:19:26.389+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T10:19:26.390+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junit_5

---

Error logs: `aarch64-darwin`

junit_5
<pre>2026-05-02T10:17:33.602+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=690d83b4-ccfc-4c2d-95ca-6d1393d811f5,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5467-2121601069/tmp.tggiIxYlSU/daemon,pid=15388,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5467-2121601069/tmp.fufMFcqn51/keystore,-Djavax.net.ssl.trustStorePassword=4C7VF4S4AULJJWDT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T10:17:33.602+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [1cc6b151-f18b-4aac-ae1a-6d888e5e830c port:49813, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=690d83b4-ccfc-4c2d-95ca-6d1393d811f5,javaHome=/nix/store/vnycnlns50zkb0pns9rd7vhpv3m0fxc4-zulu-ca-jdk-21.0.8/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-5467-2121601069/tmp.tggiIxYlSU/daemon,pid=15388,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=DISABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-XX:+HeapDumpOnOutOfMemoryError,-Xmx1g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-5467-2121601069/tmp.fufMFcqn51/keystore,-Djavax.net.ssl.trustStorePassword=4C7VF4S4AULJJWDT,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-05-02T10:17:33.607+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T10:17:33.608+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T10:17:33.609+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T10:17:33.610+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-05-02T10:17:33.610+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-05-02T10:17:33.612+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-05-02T10:17:33.612+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-05-02T10:17:33.613+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-05-02T10:17:33.617+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-05-02T10:17:33.618+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-05-02T10:17:33.618+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
