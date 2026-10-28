From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc5: make the JDK conditional on javaBindings
Date: Wed, 28 Oct 2026 13:21:04 +0000
Message-ID: <579032.c6470092640@nixpkgs.nixlore.dev>
In-Reply-To: <579032@nixpkgs.nixlore.dev>
References: <579032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579032#issuecomment-6470092640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579032`
Commit: `8a4ceb0f1aaf6f9f8927b2f3f0f41dbe4aff9c1b`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

  ✅ 6 packages built:

- cvc5
- haskellPackages.sbv
- haskellPackages.grisette
- key
- haskellPackages.linearEqSolver
- haskellPackages.crackNum

---
### `aarch64-linux`

  ✅ 8 packages built:

- cvc5
- haskellPackages.sbv
- haskellPackages.grisette
- haskellPackages.crackNum
- isabelle
- isabelle-components.isabelle-linter
- tlaps
- key

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps
- key

  ✅ 5 packages built:

- cvc5
- haskellPackages.sbv
- haskellPackages.linearEqSolver
- haskellPackages.crackNum
- haskellPackages.grisette

---

isabelle
<pre>*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 120 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 107 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 94 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 111 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 74 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 81 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 65 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 26 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
Unfinished session(s): HOL-SMT_Examples

Finished at Wed Oct 28 13:00:33 GMT 2026
0:03:41 elapsed time, 0:02:12 cpu time, factor 0.60</pre>

---

isabelle
<pre>Running phase: buildPhase
Building isabelle setup
Building HOL heap
### Building Isabelle/Scala (/nix/var/nix/builds/nix-19122-1330537350/Isabelle2025-2/lib/classes/isabelle.jar) ...
### Building Demo (/nix/var/nix/builds/nix-19122-1330537350/Isabelle2025-2/src/Tools/Demo/lib/demo.jar) ...
Started at Wed Oct 28 13:01:14 GMT 2026 (polyml-for-isabelle-2025-1_aarch64-darwin on build03)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;aarch64-darwin&quot;
ML_HOME=&quot;/nix/store/wzj1zfmy97pik6wd6xmkqc7iy5ssf846-polyml-for-isabelle-2025-1/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025-1&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2026-10-28 13:01:14.983 java[19544:28728661] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>

key
<pre>2026-10-28T12:42:11.752+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [04faa279-2d25-49eb-b997-fae1634057ec port:56940, addresses:[localhost/127.0.0.1]]
2026-10-28T12:42:11.752+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=fd486a5b-e59d-48c2-9a9b-1c126d20512f,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-24291-2770023681/tmp.nfQTMOnOlD/daemon,pid=24686,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-24291-2770023681/tmp.Vr3ksJaCMB/keystore,-Djavax.net.ssl.trustStorePassword=FBK6LA5QQFSBZYBM,-Duser.country=FR,-Duser.language=fr,-Duser.variant]
2026-10-28T12:42:11.752+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [04faa279-2d25-49eb-b997-fae1634057ec port:56940, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=fd486a5b-e59d-48c2-9a9b-1c126d20512f,javaHome=/nix/store/xr0h7rmm6a91nnsrsyp9xa5wnsb9qh70-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-24291-2770023681/tmp.nfQTMOnOlD/daemon,pid=24686,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=512m,-Xmx2g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-24291-2770023681/tmp.Vr3ksJaCMB/keystore,-Djavax.net.ssl.trustStorePassword=FBK6LA5QQFSBZYBM,-Duser.country=FR,-Duser.language=fr,-Duser.variant]
2026-10-28T12:42:11.755+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-28T12:42:11.756+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-28T12:42:11.757+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-28T12:42:11.757+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-10-28T12:42:11.758+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-10-28T12:42:11.759+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-10-28T12:42:11.759+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-10-28T12:42:11.762+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-10-28T12:42:11.763+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-10-28T12:42:11.763+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>
