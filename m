From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.73.3 -> 1.73.4
Date: Wed, 08 Apr 2026 23:57:01 +0000
Message-ID: <507964.c4210492861@nixpkgs.nixlore.dev>
In-Reply-To: <507964@nixpkgs.nixlore.dev>
References: <507964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507964#issuecomment-4210492861
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#507964](https://github.com/NixOS/nixpkgs/pull/507964)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507964`
Commit: [`47acf715023a954d2e6614245ee6d62b957eda50`](https://github.com/NixOS/nixpkgs/commit/47acf715023a954d2e6614245ee6d62b957eda50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47acf715023a954d2e6614245ee6d62b957eda50..pull/507964/head))
Merge: [`fde5e07a2fb948c254e438a2a82b4e7a6f232c69`](https://github.com/NixOS/nixpkgs/commit/fde5e07a2fb948c254e438a2a82b4e7a6f232c69)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/24156079309

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 17 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restic-browser
- restique

---

Error logs: `x86_64-linux`

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.089s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.038s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.006s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 17 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restic-browser
- restique

---

Error logs: `aarch64-linux`

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.006s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.005s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.039s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- celeste
- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restique

---

Error logs: `x86_64-darwin`

resticprofile
<pre>testing.tRunner.func1.2({0x67e60a0, 0x15a200b02970})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1977 +0x349
panic({0x67e60a0?, 0x15a200b02970?})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x6934480, 0x15a200b06aa0})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x15a200c85448)
	/nix/build/nix-6658-3843110439/source/monitor/hook/sender_test.go:79 +0xf5
testing.tRunner(0x15a200c85448, 0x15a200b02910)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 3
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	1.039s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- celeste
- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- python314Packages.rclone-python
- python314Packages.rclone-python.dist
- rclone
- rclone.man
- redu
- restic
- restique

---

Error logs: `aarch64-darwin`

resticprofile
<pre>testing.tRunner.func1.2({0x103a46f40, 0x6f81849c7e30})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1977 +0x318
panic({0x103a46f40?, 0x6f81849c7e30?})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x103b94fe0, 0x6f8184cfe4a0})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x6f8184a59688)
	/nix/build/nix-6166-113261725/source/monitor/hook/sender_test.go:79 +0xb8
testing.tRunner(0x6f8184a59688, 0x6f81849c7dd0)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 7
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.045s
FAIL</pre>
