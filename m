From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffyml: init at 1.6.1
Date: Fri, 05 Jun 2026 09:32:25 +0000
Message-ID: <527113.c4630103320@nixpkgs.nixlore.dev>
In-Reply-To: <527113@nixpkgs.nixlore.dev>
References: <527113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527113#issuecomment-4630103320
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527113`
Commit: [`5e3e20cf909c6c4c42f32fc56aa36b15c70f5a92`](https://github.com/NixOS/nixpkgs/commit/5e3e20cf909c6c4c42f32fc56aa36b15c70f5a92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e3e20cf909c6c4c42f32fc56aa36b15c70f5a92..pull/527113/head))
Merge: [`89ddbedeca27c22d066484d7fb41d6e8616897fe`](https://github.com/NixOS/nixpkgs/commit/89ddbedeca27c22d066484d7fb41d6e8616897fe)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/27006879910

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diffyml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diffyml

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- diffyml

---

diffyml
<pre>testing.tRunner.func1.2({0x5cda2e0, 0x2399e4142f00})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x5cda2e0?, 0x2399e4142f00?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x5d81b40, 0x2399e3caa510})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/szhekpisov/diffyml/pkg/diffyml.TestFetchURL_Success(0x2399e3d54d88)
	/nix/build/nix-11247-4286148748/source/pkg/diffyml/remote_test.go:69 +0x69
testing.tRunner(0x2399e3d54d88, 0x5d795b8)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/szhekpisov/diffyml/pkg/diffyml	1.245s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- diffyml

---

diffyml
<pre>testing.tRunner.func1.2({0x1016b0180, 0xaddffda4d70})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1016b0180?, 0xaddffda4d70?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x101757680, 0xaddff87e9a8})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/szhekpisov/diffyml/pkg/diffyml.TestFetchURL_Success(0xaddffa7e008)
	/nix/build/nix-12105-114934541/source/pkg/diffyml/remote_test.go:69 +0x60
testing.tRunner(0xaddffa7e008, 0x10174f138)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/szhekpisov/diffyml/pkg/diffyml	0.168s
FAIL</pre>
