From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl-lsp: init at 0.6.0
Date: Fri, 06 Mar 2026 14:44:51 +0000
Message-ID: <497181.c4012164997@nixpkgs.nixlore.dev>
In-Reply-To: <497181@nixpkgs.nixlore.dev>
References: <497181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497181#issuecomment-4012164997
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the less truncated error log, on `aarch64-darwin`
```
pkl-lsp> Welcome to Gradle 9.3.1!
pkl-lsp> 
pkl-lsp> Here are the highlights of this release:
pkl-lsp>  - Test reporting improvements
pkl-lsp>  - Error and warning improvements
pkl-lsp>  - Build authoring improvements
pkl-lsp> 
pkl-lsp> For more details see https://docs.gradle.org/9.3.1/release-notes.html
pkl-lsp> 
pkl-lsp> To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
pkl-lsp> 
pkl-lsp> FAILURE: Build failed with an exception.
pkl-lsp> 
pkl-lsp> * What went wrong:
pkl-lsp> Could not connect to the Gradle daemon.
pkl-lsp> Daemon uid: e57eae6b-05cf-4bcb-9697-2f1d58148c67 with diagnostics:
pkl-lsp> Daemon pid: 6197
pkl-lsp>   log file: /nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon/9.3.1/daemon-6197.out.log
pkl-lsp> ----- Last 20 lines from daemon log file - daemon-6197.out.log -----
pkl-lsp> 2026-03-06T14:29:54.203+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
pkl-lsp> 2026-03-06T14:29:54.203+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
pkl-lsp> 2026-03-06T14:29:54.203+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
pkl-lsp> 2026-03-06T14:29:54.251+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=e57eae6b-05cf-4bcb-9697-2f1d58148c67,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon,pid=6197,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4042-683092109/tmp.KZ5ZRi6BXu/keystore,-Djavax.net.ssl.trustStorePassword=UPOGJYONVHF3OFFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
pkl-lsp> 2026-03-06T14:29:54.258+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [695ab4f8-237e-4dd3-af0b-17b2df306662 port:49259, addresses:[localhost/127.0.0.1]].
pkl-lsp> 2026-03-06T14:29:54.270+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Fri Mar 06 14:29:54 UTC 2026, with address: [695ab4f8-237e-4dd3-af0b-17b2df306662 port:49259, addresses:[localhost/127.0.0.1]]
pkl-lsp> 2026-03-06T14:29:54.271+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [695ab4f8-237e-4dd3-af0b-17b2df306662 port:49259, addresses:[localhost/127.0.0.1]]
pkl-lsp> 2026-03-06T14:29:54.271+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=e57eae6b-05cf-4bcb-9697-2f1d58148c67,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon,pid=6197,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4042-683092109/tmp.KZ5ZRi6BXu/keystore,-Djavax.net.ssl.trustStorePassword=UPOGJYONVHF3OFFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
pkl-lsp> 2026-03-06T14:29:54.271+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [695ab4f8-237e-4dd3-af0b-17b2df306662 port:49259, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=e57eae6b-05cf-4bcb-9697-2f1d58148c67,javaHome=/nix/store/g2m73l2987sld7zzv8hshadghp2y2k84-zulu-ca-jdk-25.0.0/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-4042-683092109/tmp.bnVEHxwTYs/daemon,pid=6197,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=utf-8,-Djavax.net.ssl.trustStore=/nix/build/nix-4042-683092109/tmp.KZ5ZRi6BXu/keystore,-Djavax.net.ssl.trustStorePassword=UPOGJYONVHF3OFFT,-Duser.country=US,-Duser.language=en,-Duser.variant]
pkl-lsp> 2026-03-06T14:29:54.276+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.278+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.278+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.279+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.280+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.283+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
pkl-lsp> 2026-03-06T14:29:54.284+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
pkl-lsp> 2026-03-06T14:29:54.284+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
pkl-lsp> 2026-03-06T14:29:54.294+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
pkl-lsp> 2026-03-06T14:29:54.298+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
pkl-lsp> 2026-03-06T14:29:54.298+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----
```
could this be related to `__darwinAllowLocalNetworking = true;` ?

edit: it's the sandbox, it has to be turned off

and the x86_64-darwin build fails because it's missing the zig binary hash for that os-arch combo
https://github.com/apple/pkl-lsp/blob/e546ce66340d0a2a40fad9299503584c27ccefba/gradle/libs.versions.toml#L23-L26
