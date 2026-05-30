From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.103.0 -> 2.104.1
Date: Sat, 30 May 2026 11:11:47 +0000
Message-ID: <524618.c4582622580@nixpkgs.nixlore.dev>
In-Reply-To: <524618@nixpkgs.nixlore.dev>
References: <524618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524618#issuecomment-4582622580
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524618`
Commit: [`7f3274366b88ea346d805a9ca82d5daf95fd7b1f`](https://github.com/NixOS/nixpkgs/commit/7f3274366b88ea346d805a9ca82d5daf95fd7b1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f3274366b88ea346d805a9ca82d5daf95fd7b1f..pull/524618/head))
Merge: [`b45477205764ff11da2c880941ba8c3e298b5e83`](https://github.com/NixOS/nixpkgs/commit/b45477205764ff11da2c880941ba8c3e298b5e83)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/26682109307

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jfrog-cli

---

Error logs: `x86_64-darwin`

jfrog-cli
<pre>testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x1053ec820?, 0x1d0ba8c2a3e0?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1059444c0, 0x1d0ba85903c0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/jfrog/jfrog-cli.startMockServer(0x0?)
	/nix/build/nix-12033-4037554094/source/metrics_visibility_test.go:55 +0xf6
github.com/jfrog/jfrog-cli.TestVisibilitySendUsage_RtPing_Flags(0x1d0ba8a3b8c8)
	/nix/build/nix-12033-4037554094/source/metrics_visibility_test.go:157 +0x39
testing.tRunner(0x1d0ba8a3b8c8, 0x10592af38)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/jfrog/jfrog-cli	2.919s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jfrog-cli

---

Error logs: `aarch64-darwin`

jfrog-cli
<pre>testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1050a9ea0?, 0x5d08bb584b40?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x105601500, 0x5d08bb14a900})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/jfrog/jfrog-cli.startMockServer(0x5d08bacbee38?)
	/nix/build/nix-5019-1955833141/source/metrics_visibility_test.go:55 +0xfc
github.com/jfrog/jfrog-cli.TestVisibilitySendUsage_RtPing_Flags(0x5d08baf95b08)
	/nix/build/nix-5019-1955833141/source/metrics_visibility_test.go:157 +0x30
testing.tRunner(0x5d08baf95b08, 0x1055e7f98)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/jfrog/jfrog-cli	0.104s
FAIL</pre>
