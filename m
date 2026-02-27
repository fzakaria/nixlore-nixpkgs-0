From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junie: init at 888.26
Date: Fri, 27 Feb 2026 16:15:58 +0000
Message-ID: <494818.c3973798032@nixpkgs.nixlore.dev>
In-Reply-To: <494818@nixpkgs.nixlore.dev>
References: <494818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494818#issuecomment-3973798032
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494818`
Commit: [`e188b90fd37292bd34eb09ef2c2c8895fdba7e3d`](https://github.com/NixOS/nixpkgs/commit/e188b90fd37292bd34eb09ef2c2c8895fdba7e3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e188b90fd37292bd34eb09ef2c2c8895fdba7e3d..pull/494818/head))
Merge: [`471679683e5b39c3c8b19563a9676e4a020659a5`](https://github.com/NixOS/nixpkgs/commit/471679683e5b39c3c8b19563a9676e4a020659a5)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/22493895613

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- junie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- junie

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junie

---

Error logs: `aarch64-darwin`

junie
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4932-4108562892/ in /nix/store/fkjvyb5xwzjbbgqq32ai3iwgif1qkw0w-junie-888.26...
patching script interpreter paths in /nix/store/fkjvyb5xwzjbbgqq32ai3iwgif1qkw0w-junie-888.26
stripping (with command strip and flags -S) in  /nix/store/fkjvyb5xwzjbbgqq32ai3iwgif1qkw0w-junie-888.26/bin /nix/store/fkjvyb5xwzjbbgqq32ai3iwgif1qkw0w-junie-888.26/Applications
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 888.26 in the output of the command /nix/store/fkjvyb5xwzjbbgqq32ai3iwgif1qkw0w-junie-888.26/bin/junie --version
Exception in thread &quot;main&quot; java.nio.file.FileSystemException: /var/empty/.junie: Operation not permitted
	at java.base/sun.nio.fs.UnixException.translateToIOException(Unknown Source)
	at java.base/sun.nio.fs.UnixException.rethrowAsIOException(Unknown Source)
	at java.base/sun.nio.fs.UnixException.rethrowAsIOException(Unknown Source)
	at java.base/sun.nio.fs.UnixFileSystemProvider.createDirectory(Unknown Source)
	at java.base/java.nio.file.Files.createDirectory(Unknown Source)
	at java.base/java.nio.file.Files.createAndCheckIsDirectory(Unknown Source)
	at java.base/java.nio.file.Files.createDirectories(Unknown Source)
	at com.intellij.ml.llm.matterhorn.ej.app.cli.standalone.MainKt.initLogbackAndJunieHome(Main.kt:111)
	at com.intellij.ml.llm.matterhorn.ej.app.cli.standalone.MainKt.main(Main.kt:40)
Failed to launch JVM</pre>
