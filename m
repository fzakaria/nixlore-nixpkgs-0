From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.70.3 -> 1.71.0
Date: Sat, 23 Aug 2025 14:32:49 +0000
Message-ID: <436081.c3217062181@nixpkgs.nixlore.dev>
In-Reply-To: <436081@nixpkgs.nixlore.dev>
References: <436081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436081#issuecomment-3217062181
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436081`
Commit: [`9eaf0db452c748e1071669784cf0f87a3a2d7bc5`](https://github.com/NixOS/nixpkgs/commit/9eaf0db452c748e1071669784cf0f87a3a2d7bc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9eaf0db452c748e1071669784cf0f87a3a2d7bc5..pull/436081/head))
Merge: [`dca50f45763bd3f1b436dbd6cb75654a767baf73`](https://github.com/NixOS/nixpkgs/commit/dca50f45763bd3f1b436dbd6cb75654a767baf73)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17176242003

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- ludusavi
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic
- resticprofile
- restique

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- ludusavi
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic
- resticprofile
- restique

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- celeste
- resticprofile
- restique

  :white_check_mark: 10 packages built:

- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic

---

Error logs: `x86_64-darwin`

backrest
<pre>Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 5 minutes 41 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.8.1.drv-8362-1862146329/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/garethgeorge/backrest/internal/api	1.502s
FAIL</pre>

celeste
<pre>   Compiling tokio-macros v2.3.0
   Compiling mio v0.8.11
   Compiling socket2 v0.5.7
   Compiling num_cpus v1.16.0
   Compiling atty v0.2.14
   Compiling cookie v0.18.1
   Compiling prettyplease v0.2.20
   Compiling ref-cast v1.0.23
   Compiling fnv v1.0.7
   Compiling new_debug_unreachable v1.0.6
   Compiling semver v1.0.23
   Compiling ansi_term v0.12.1
   Compiling strsim v0.8.0
   Compiling gio v0.16.7
   Compiling vec_map v0.8.2
   Compiling clap v2.34.0
   Compiling tokio v1.38.0
   Compiling phf v0.8.0
   Compiling async-std v1.12.0
   Compiling futures-rustls v0.22.2</pre>

resticprofile
<pre>Building subPackage ./schedule
Building subPackage ./schedule/mocks
Building subPackage ./schtasks
package github.com/creativeprojects/resticprofile/schtasks: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-8362-1862146331/source/schtasks
Building subPackage ./shell
Building subPackage ./shell/echo
Building subPackage ./shell/mock
Building subPackage ./systemd
package github.com/creativeprojects/resticprofile/systemd: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-8362-1862146331/source/systemd
Building subPackage ./term
Building subPackage ./user
Building subPackage ./util
Building subPackage ./util/collect
Building subPackage ./util/maybe
Building subPackage ./util/shutdown
Building subPackage ./util/templates
Building subPackage ./win
buildPhase completed in 5 minutes 36 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- celeste
- resticprofile
- restique

  :white_check_mark: 10 packages built:

- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic

---

Error logs: `aarch64-darwin`

backrest
<pre>Building subPackage ./internal/oplog/bboltstore/indexutil
Building subPackage ./internal/oplog/bboltstore/serializationutil
Building subPackage ./internal/oplog/memstore
Building subPackage ./internal/oplog/sqlitestore
Building subPackage ./internal/oplog/storetests
github.com/garethgeorge/backrest/internal/oplog/storetests: no non-test Go files in /nix/build/nix-build-backrest-1.8.1.drv-5926-1609295450/source/internal/oplog/storetests
Building subPackage ./internal/orchestrator
Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 2 minutes 13 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

celeste
<pre>   Compiling futures-intrusive v0.4.2
   Compiling markup5ever v0.10.1
   Compiling sqlx-rt v0.6.3
   Compiling parking_lot v0.12.3
   Compiling phf_generator v0.11.2
   Compiling webpki-roots v0.22.6
   Compiling sea-query-derive v0.2.0
   Compiling atoi v1.0.0
   Compiling gtk4-sys v0.5.5
   Compiling futures v0.3.30
   Compiling crossbeam-queue v0.3.11
   Compiling phf_shared v0.9.0
   Compiling cssparser v0.27.2
   Compiling ref-cast-impl v1.0.23
   Compiling hashlink v0.8.4
   Compiling malloc_buf v0.0.6
   Compiling libloading v0.8.3
   Compiling hex v0.4.3
   Compiling home v0.5.9
   Compiling rustversion v1.0.17</pre>

resticprofile
<pre>testing.tRunner.func1.2({0x1055cfaa0, 0x14000053e10})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1737 +0x334
panic({0x1055cfaa0?, 0x14000053e10?})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1057140e0, 0x14000436460})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x140003b6c40)
	/nix/build/nix-build-resticprofile-0.31.0.drv-5926-1609295452/source/monitor/hook/sender_test.go:79 +0xc0
testing.tRunner(0x140003b6c40, 0x14000053db0)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 7
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.046s
FAIL</pre>
