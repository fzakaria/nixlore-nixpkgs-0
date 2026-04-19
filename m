From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: unbreak darwin build
Date: Sun, 19 Apr 2026 16:12:55 +0000
Message-ID: <511412.c4276304201@nixpkgs.nixlore.dev>
In-Reply-To: <511412@nixpkgs.nixlore.dev>
References: <511412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511412#issuecomment-4276304201
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511412`
Commit: [`0ad3795b645932d71e8e0259fe439f079b97d519`](https://github.com/NixOS/nixpkgs/commit/0ad3795b645932d71e8e0259fe439f079b97d519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ad3795b645932d71e8e0259fe439f079b97d519..pull/511412/head))
Merge: [`6f78cf2c48fc83891493607ecf2751db4a8c56ab`](https://github.com/NixOS/nixpkgs/commit/6f78cf2c48fc83891493607ecf2751db4a8c56ab)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/24632976508

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---

Error logs: `x86_64-darwin`

modrinth-app-unwrapped
<pre>  2026-04-19T16:10:04.908+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-04-19T16:10:04.917+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-04-19T16:10:04.922+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-04-19T16:10:04.932+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-04-19T16:10:04.933+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-04-19T16:10:04.941+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-04-19T16:10:04.945+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
  2026-04-19T16:10:04.947+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
  2026-04-19T16:10:04.985+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
  2026-04-19T16:10:05.002+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
  2026-04-19T16:10:05.003+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

  * Try:
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>  2026-04-19T15:59:36.439+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-04-19T15:59:36.443+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-04-19T15:59:36.444+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-04-19T15:59:36.447+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  2026-04-19T15:59:36.448+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  2026-04-19T15:59:36.454+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  2026-04-19T15:59:36.456+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
  2026-04-19T15:59:36.456+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
  2026-04-19T15:59:36.462+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
  2026-04-19T15:59:36.470+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
  2026-04-19T15:59:36.471+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

  * Try:
  &gt; Run with --stacktrace option to get the stack trace.
  &gt; Run with --info or --debug option to get more log output.
  &gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
  &gt; Get more help at https://help.gradle.org.
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
