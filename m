From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.74.0 -> 1.74.1
Date: Wed, 13 May 2026 15:46:48 +0000
Message-ID: <519821.c4442769050@nixpkgs.nixlore.dev>
In-Reply-To: <519821@nixpkgs.nixlore.dev>
References: <519821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519821#issuecomment-4442769050
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519821`
Commit: [`7033a4c2cc2de4598b122329ab628b1c6532105d`](https://github.com/NixOS/nixpkgs/commit/7033a4c2cc2de4598b122329ab628b1c6532105d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7033a4c2cc2de4598b122329ab628b1c6532105d..pull/519821/head))
Merge: [`d69d9761c6befe97ceda68c6b7ed0a19f6e447d3`](https://github.com/NixOS/nixpkgs/commit/d69d9761c6befe97ceda68c6b7ed0a19f6e447d3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25808062291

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
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.009s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.004s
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
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.004s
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
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.033s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.004s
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
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.018s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- celeste
- resticprofile

  :white_check_mark: 13 packages built:

- backrest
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
<pre>testing.tRunner.func1.2({0x1012aef40, 0x4b54829a3df0})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x1012aef40?, 0x4b54829a3df0?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1013fcfe0, 0x4b5482cd6480})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x4b5482a01688)
	/nix/build/nix-8797-1584733821/source/monitor/hook/sender_test.go:79 +0xb8
testing.tRunner(0x4b5482a01688, 0x4b54829a3d90)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 19
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.030s
FAIL</pre>
