From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.106 -> 6.4.128
Date: Fri, 24 Apr 2026 09:12:14 +0000
Message-ID: <512461.c4311989470@nixpkgs.nixlore.dev>
In-Reply-To: <512461@nixpkgs.nixlore.dev>
References: <512461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512461#issuecomment-4311989470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512461`
Commit: `0f954232f5734019a29f8c756574bfbceaa5842a`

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
<pre>2026-04-24T09:12:02.787+0000 [INFO] [org.gradle.launcher.daemon.server.exec.LogToClient] The client will now receive all logging from the daemon (pid: 143). The daemon log file: /build/tmp.J70K3fUbNq/daemon/8.14.4/daemon-143.out.log
2026-04-24T09:12:02.789+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.RequestStopIfSingleUsedDaemon] Requesting daemon stop after processing Build{id=38d41821-cb0b-4020-9e5d-7d543d516d69, currentDir=/build/source}
2026-04-24T09:12:02.789+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Daemon will be stopped at the end of the build
2026-04-24T09:12:02.789+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] Stop as soon as idle requested. The daemon is busy
2026-04-24T09:12:02.790+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon stop has been requested. Sleeping until state changes.
2026-04-24T09:12:02.791+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] The daemon has started executing the build.
2026-04-24T09:12:02.791+0000 [DEBUG] [org.gradle.launcher.daemon.server.exec.ExecuteBuild] Executing build with daemon context: DefaultDaemonContext[uid=3f4ec82b-9300-4875-821b-df53d03bedb0,javaHome=/nix/store/4h2wfqxikm3r0af0lx5fzfsyv3gl3s0r-openjdk-11.0.31+0/lib/openjdk,javaVersion=11,javaVendor=Oracle Corporation,daemonRegistryDir=/build/tmp.J70K3fUbNq/daemon,pid=143,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:MaxMetaspaceSize=384m,-XX:+HeapDumpOnOutOfMemoryError,-Xms256m,-Xmx512m,-Dfile.encoding=US-ASCII,-Djavax.net.ssl.trustStore=/build/tmp.eJz4D4cJHy/keystore,-Djavax.net.ssl.trustStorePassword=MGSUWNMMRNBDEI5W,-Duser.country=US,-Duser.language=en,-Duser.variant]----- End of the daemon log -----

JVM crash log found: file:///build/source/hs_err_pid143.log

FAILURE: Build failed with an exception.

* What went wrong:
Gradle build daemon disappeared unexpectedly (it may have been killed or may have crashed)

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
