From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 14:09:38 +0000
Message-ID: <524323.c4544865602@nixpkgs.nixlore.dev>
In-Reply-To: <524323@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#issuecomment-4544865602
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524323`
Commit: [`4513cdf164f0db87afc72a4036bcaa9ddc420d4f`](https://github.com/NixOS/nixpkgs/commit/4513cdf164f0db87afc72a4036bcaa9ddc420d4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4513cdf164f0db87afc72a4036bcaa9ddc420d4f..pull/524323/head))
Merge: [`18de9f209970feb94787d859a43d3359d3556c0a`](https://github.com/NixOS/nixpkgs/commit/18de9f209970feb94787d859a43d3359d3556c0a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26452617901

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- celeste
- resticprofile

  :white_check_mark: 12 packages built:

- backrest
- git-annex-remote-rclone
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
<pre>testing.tRunner.func1.2({0x3ed70a0, 0x1bbaa1afc980})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x3ed70a0?, 0x1bbaa1afc980?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x4025480, 0x1bbaa1b2cae0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x1bbaa1c0e6c8)
	/nix/build/nix-11085-3865161631/source/monitor/hook/sender_test.go:79 +0xf5
testing.tRunner(0x1bbaa1c0e6c8, 0x1bbaa1afc920)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 35
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.986s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- celeste
- resticprofile

  :white_check_mark: 12 packages built:

- backrest
- git-annex-remote-rclone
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
<pre>testing.tRunner.func1.2({0x105362f40, 0x9e119cc1e30})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x105362f40?, 0x9e119cc1e30?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1054b0fe0, 0x9e119ff84a0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/creativeprojects/resticprofile/monitor/hook.TestSend.func1(0x9e119d53688)
	/nix/build/nix-3915-3261033215/source/monitor/hook/sender_test.go:79 +0xb8
testing.tRunner(0x9e119d53688, 0x9e119cc1dd0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 7
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/creativeprojects/resticprofile/monitor/hook	0.045s
FAIL</pre>
