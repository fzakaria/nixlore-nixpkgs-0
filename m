From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-{,jre-}bin-24: drop, open{jdk,jfx}24: drop
Date: Sat, 04 Oct 2025 15:42:19 +0000
Message-ID: <448547.c3368365924@nixpkgs.nixlore.dev>
In-Reply-To: <448547@nixpkgs.nixlore.dev>
References: <448547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448547#issuecomment-3368365924
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448547`
Commit: [`79ad210fae5b6fea09c14810ef54084b8509794d`](https://github.com/NixOS/nixpkgs/commit/79ad210fae5b6fea09c14810ef54084b8509794d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79ad210fae5b6fea09c14810ef54084b8509794d..pull/448547/head))
Merge: [`33262a7ba7f686bd0655679b0307ebd4edb7dbfa`](https://github.com/NixOS/nixpkgs/commit/33262a7ba7f686bd0655679b0307ebd4edb7dbfa)

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/18245741726

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ed-odyssey-materials-helper

  :white_check_mark: 7 packages built:

- jdk25 (openjdk25)
- jdk25.debug (openjdk25.debug)
- jdk25_headless (openjdk25_headless)
- jdk25_headless.debug (openjdk25_headless.debug)
- jre25_minimal
- openjfx25
- weasis

---

Error logs: `x86_64-linux`

ed-odyssey-materials-helper
<pre>	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.LogToClient.doBuild(LogToClient.java:63)
	at org.gradle.launcher.daemon.server.exec.BuildCommandOnly.execute(BuildCommandOnly.java:37)
	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.EstablishBuildEnvironment.doBuild(EstablishBuildEnvironment.java:84)
	at org.gradle.launcher.daemon.server.exec.BuildCommandOnly.execute(BuildCommandOnly.java:37)
	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.StartBuildOrRespondWithBusy$1.run(StartBuildOrRespondWithBusy.java:52)
	at org.gradle.launcher.daemon.server.DaemonStateCoordinator.lambda$runCommand$0(DaemonStateCoordinator.java:321)
	at org.gradle.internal.concurrent.ExecutorPolicy$CatchAndRecordFailures.onExecute(ExecutorPolicy.java:64)
	at org.gradle.internal.concurrent.AbstractManagedExecutor$1.run(AbstractManagedExecutor.java:48)
Caused by: java.lang.IllegalArgumentException: Unsupported class file major version 69
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:200)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:180)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:166)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:288)
	... 212 more

BUILD FAILED in 10s</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ed-odyssey-materials-helper

  :white_check_mark: 7 packages built:

- jdk25 (openjdk25)
- jdk25.debug (openjdk25.debug)
- jdk25_headless (openjdk25_headless)
- jdk25_headless.debug (openjdk25_headless.debug)
- jre25_minimal
- openjfx25
- weasis

---

Error logs: `aarch64-linux`

ed-odyssey-materials-helper
<pre>	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.LogToClient.doBuild(LogToClient.java:63)
	at org.gradle.launcher.daemon.server.exec.BuildCommandOnly.execute(BuildCommandOnly.java:37)
	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.EstablishBuildEnvironment.doBuild(EstablishBuildEnvironment.java:84)
	at org.gradle.launcher.daemon.server.exec.BuildCommandOnly.execute(BuildCommandOnly.java:37)
	at org.gradle.launcher.daemon.server.api.DaemonCommandExecution.proceed(DaemonCommandExecution.java:104)
	at org.gradle.launcher.daemon.server.exec.StartBuildOrRespondWithBusy$1.run(StartBuildOrRespondWithBusy.java:52)
	at org.gradle.launcher.daemon.server.DaemonStateCoordinator.lambda$runCommand$0(DaemonStateCoordinator.java:321)
	at org.gradle.internal.concurrent.ExecutorPolicy$CatchAndRecordFailures.onExecute(ExecutorPolicy.java:64)
	at org.gradle.internal.concurrent.AbstractManagedExecutor$1.run(AbstractManagedExecutor.java:48)
Caused by: java.lang.IllegalArgumentException: Unsupported class file major version 69
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:200)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:180)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:166)
	at groovyjarjarasm.asm.ClassReader.&lt;init&gt;(ClassReader.java:288)
	... 212 more

BUILD FAILED in 6s</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weasis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- weasis
