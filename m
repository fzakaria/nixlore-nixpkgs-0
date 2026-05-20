From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ralphex: init at 1.3.2
Date: Wed, 20 May 2026 14:59:03 +0000
Message-ID: <522260.c4499666655@nixpkgs.nixlore.dev>
In-Reply-To: <522260@nixpkgs.nixlore.dev>
References: <522260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522260#issuecomment-4499666655
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522260`
Commit: [`b39280417af4fa21586eeab1473784defd5ee939`](https://github.com/NixOS/nixpkgs/commit/b39280417af4fa21586eeab1473784defd5ee939) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b39280417af4fa21586eeab1473784defd5ee939..pull/522260/head))
Merge: [`8e72ac5933c841c0c6dcb68000444ff544c3df41`](https://github.com/NixOS/nixpkgs/commit/8e72ac5933c841c0c6dcb68000444ff544c3df41)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/26170245881

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ralphex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ralphex

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ralphex

---

Error logs: `x86_64-darwin`

ralphex
<pre>testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x2dfacc0?, 0x26019a786460?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x2eeaea0, 0x26019a786430})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/umputun/ralphex/pkg/web.subscribeSSEEvents(0x26019cdea488, 0x26019a62d9e0)
	/nix/build/nix-8493-2808965305/source/pkg/web/watcher_test.go:568 +0x7b
github.com/umputun/ralphex/pkg/web.TestSession_StopTailingCapturesOffset.func3(0x26019cdea488)
	/nix/build/nix-8493-2808965305/source/pkg/web/session_test.go:423 +0x1ee
testing.tRunner(0x26019cdea488, 0x2ee4040)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 359
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/umputun/ralphex/pkg/web	5.566s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ralphex

---

Error logs: `aarch64-darwin`

ralphex
<pre>testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x105197b40?, 0x54b740aac060?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x105287a00, 0x54b740aac010})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/umputun/ralphex/pkg/web.subscribeSSEEvents(0x54b7406dc908, 0x54b74067d320)
	/nix/build/nix-8690-4053727487/source/pkg/web/watcher_test.go:568 +0x74
github.com/umputun/ralphex/pkg/web.TestSession_StopTailingCapturesOffset.func3(0x54b7406dc908)
	/nix/build/nix-8690-4053727487/source/pkg/web/session_test.go:423 +0x1ac
testing.tRunner(0x54b7406dc908, 0x105280ba0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 478
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/umputun/ralphex/pkg/web	2.227s
FAIL</pre>
