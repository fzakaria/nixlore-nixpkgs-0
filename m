From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.banal: 1.0.6 -> 1.1.2; migrate to pyproject + modernize
Date: Sun, 14 Jun 2026 13:18:03 +0000
Message-ID: <528645.c4701868658@nixpkgs.nixlore.dev>
In-Reply-To: <528645@nixpkgs.nixlore.dev>
References: <528645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528645#issuecomment-4701868658
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528645`
Commit: [`07f7e3a7cefe253d15ae95531c76c689934685c6`](https://github.com/NixOS/nixpkgs/commit/07f7e3a7cefe253d15ae95531c76c689934685c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07f7e3a7cefe253d15ae95531c76c689934685c6..pull/528645/head))
Merge: [`927d20696d44ede48ad1609ca6dc291b58fbb6a9`](https://github.com/NixOS/nixpkgs/commit/927d20696d44ede48ad1609ca6dc291b58fbb6a9)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/27499582519

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- androguard
- androguard.dist
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- jadx
- python313Packages.banal
- python313Packages.banal.dist
- python313Packages.fingerprints
- python313Packages.fingerprints.dist
- python313Packages.normality
- python313Packages.normality.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python314Packages.banal
- python314Packages.banal.dist
- python314Packages.fingerprints
- python314Packages.fingerprints.dist
- python314Packages.normality
- python314Packages.normality.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- androguard
- androguard.dist
- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- jadx
- python313Packages.banal
- python313Packages.banal.dist
- python313Packages.fingerprints
- python313Packages.fingerprints.dist
- python313Packages.normality
- python313Packages.normality.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python314Packages.banal
- python314Packages.banal.dist
- python314Packages.fingerprints
- python314Packages.fingerprints.dist
- python314Packages.normality
- python314Packages.normality.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- python314Packages.scancode-toolkit
- python314Packages.scancode-toolkit.dist
- quark-engine
- quark-engine.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 20 packages built:

- androguard
- androguard.dist
- fdroidserver
- fdroidserver.dist
- python313Packages.banal
- python313Packages.banal.dist
- python313Packages.fingerprints
- python313Packages.fingerprints.dist
- python313Packages.normality
- python313Packages.normality.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python314Packages.banal
- python314Packages.banal.dist
- python314Packages.fingerprints
- python314Packages.fingerprints.dist
- python314Packages.normality
- python314Packages.normality.dist
- python314Packages.rigour
- python314Packages.rigour.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx

  :white_check_mark: 22 packages built:

- androguard
- androguard.dist
- fdroidserver
- fdroidserver.dist
- python313Packages.banal
- python313Packages.banal.dist
- python313Packages.fingerprints
- python313Packages.fingerprints.dist
- python313Packages.normality
- python313Packages.normality.dist
- python313Packages.rigour
- python313Packages.rigour.dist
- python314Packages.banal
- python314Packages.banal.dist
- python314Packages.fingerprints
- python314Packages.fingerprints.dist
- python314Packages.normality
- python314Packages.normality.dist
- python314Packages.rigour
- python314Packages.rigour.dist
- quark-engine
- quark-engine.dist

---

Error logs: `aarch64-darwin`

diffoscope
<pre>has_null_source = False, has_details = True

    def assert_non_existing(
        monkeypatch, fixture, has_null_source=True, has_details=True
    ):
        monkeypatch.setattr(Config(), &quot;new_file&quot;, True)
        assert Config().new_file, &quot;Did not get patched&quot;

        difference = fixture.compare(MissingFile(&quot;/nonexisting&quot;, fixture))

        assert difference.source2 == &quot;/nonexisting&quot;
&gt;       assert not has_details or len(difference.details) &gt; 0
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/nonexisting.py:34: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_hdf.py::test_diff - IndexError: list index out of range
FAILED tests/comparators/test_hdf.py::test_compare_non_existing - AssertionError
===== 2 failed, 684 passed, 60 skipped, 15 deselected, 1 xpassed in 53.09s =====</pre>

jadx
<pre>2026-06-14T13:06:15.107+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=b8785277-d6bf-4430-b014-3d0e520a0e63,javaHome=/nix/store/bp2gjhd8vfyv2hg0i90sba2wp47vvflg-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10303-958868588/tmp.NJ3BMXKl7V/daemon,pid=20902,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-10303-958868588/tmp.fikV7rzBht/keystore,-Djavax.net.ssl.trustStorePassword=WK442GXC6UQ573SB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-14T13:06:15.108+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [28e8c37e-b8b3-425c-b19e-1adea505e4e0 port:49190, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=b8785277-d6bf-4430-b014-3d0e520a0e63,javaHome=/nix/store/bp2gjhd8vfyv2hg0i90sba2wp47vvflg-zulu-ca-jdk-21.0.11/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-10303-958868588/tmp.NJ3BMXKl7V/daemon,pid=20902,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-XX:+IgnoreUnrecognizedVMOptions,--add-exports=jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED,--add-exports=jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-10303-958868588/tmp.fikV7rzBht/keystore,-Djavax.net.ssl.trustStorePassword=WK442GXC6UQ573SB,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-06-14T13:06:15.112+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-14T13:06:15.114+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-14T13:06:15.114+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-14T13:06:15.115+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-06-14T13:06:15.115+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-06-14T13:06:15.117+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-06-14T13:06:15.117+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-06-14T13:06:15.118+0000 [DEBUG] [org.gradle.launcher.daemon.bootstrap.DaemonStartupCommunication] Completed writing the daemon greeting. Closing streams...
2026-06-14T13:06:15.122+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-06-14T13:06:15.123+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-06-14T13:06:15.124+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.</pre>
