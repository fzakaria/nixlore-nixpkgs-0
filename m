From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metasploit: 6.4.53 -> 6.4.106
Date: Fri, 09 Jan 2026 00:01:24 +0000
Message-ID: <478152.c3726433931@nixpkgs.nixlore.dev>
In-Reply-To: <478152@nixpkgs.nixlore.dev>
References: <478152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478152#issuecomment-3726433931
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478152`
Commit: `5a94f6b14b8a5aa24b0b2020f81edc68ee6d2d17`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit

---

Error logs: `x86_64-linux`

armitage
<pre>2026-01-09T00:00:05.038+0000 [INFO] [org.gradle.launcher.daemon.server.exec.LogToClient] The client will now receive all logging from the daemon (pid: 152). The daemon log file: /build/tmp.kRxhbvKTtW/daemon/8.14.3/daemon-152.out.log
2026-01-09T00:00:05.039+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.RequestStopIfSingleUsedDaemon] Requesting daemon stop after processing Build{id=20ef7a6a-e09b-4f4f-823f-ea03719b164d, currentDir=/build/source}
2026-01-09T00:00:05.039+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Daemon will be stopped at the end of the build
2026-01-09T00:00:05.039+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Stop as soon as idle requested. The daemon is busy
2026-01-09T00:00:05.039+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon stop has been requested. Sleeping until state changes.
2026-01-09T00:00:05.040+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] The daemon has started executing the build.
2026-01-09T00:00:05.040+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] Executing build with daemon context: DefaultDaemonContext[uid=fe3b5dbe-e4aa-43bb-83fc-e623e5bcc774,javaHome=/nix/store/pw3bd0yvsyvfk44p80jp8vgpx5pfj4rj-openjdk-11.0.29+7/lib/openjdk,javaVersion=11,javaVendor=Oracle Corporation,daemonRegistryDir=/build/tmp.kRxhbvKTtW/daemon,pid=152,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=US-ASCII,-Djavax.net.ssl.trustStore=/build/tmp.kuO6lFifia/keystore,-Djavax.net.ssl.trustStorePassword=7CW4JZZFASWEQKJ2,-Duser.country=US,-Duser.language=en,-Duser.variant]----- End of the daemon log -----

JVM crash log found: file:///build/source/hs_err_pid152.log

FAILURE: Build failed with an exception.

* What went wrong:
Gradle build daemon disappeared unexpectedly (it may have been killed or may have crashed)

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
