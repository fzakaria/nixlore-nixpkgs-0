From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplelogin-cli: init at 0.3.0
Date: Thu, 28 May 2026 06:57:05 +0000
Message-ID: <525121.c4561515452@nixpkgs.nixlore.dev>
In-Reply-To: <525121@nixpkgs.nixlore.dev>
References: <525121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525121#issuecomment-4561515452
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525121`
Commit: [`44006c4bdc616c3da7c2fcf41002e92445eb3485`](https://github.com/NixOS/nixpkgs/commit/44006c4bdc616c3da7c2fcf41002e92445eb3485) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44006c4bdc616c3da7c2fcf41002e92445eb3485..pull/525121/head))
Merge: [`76b1278b9afbfaed37223e849a17dfb9503279b6`](https://github.com/NixOS/nixpkgs/commit/76b1278b9afbfaed37223e849a17dfb9503279b6)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/26559494307

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplelogin-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplelogin-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- simplelogin-cli

---

simplelogin-cli
<pre>testing.tRunner.func1.2({0x611eb80, 0x883b3a92710})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x611eb80?, 0x883b3a92710?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x61a97a0, 0x883b3a926d0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/mexcool/simplelogin-cli/internal/api.TestResolveAliasID_EmailInput_Found(0x883b3b8f448)
	/nix/build/nix-11285-1506330688/source/internal/api/client_test.go:122 +0x69
testing.tRunner(0x883b3b8f448, 0x61a5670)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/mexcool/simplelogin-cli/internal/api	0.513s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- simplelogin-cli

---

simplelogin-cli
<pre>testing.tRunner.func1.2({0x100e3ca00, 0x6f2f78484740})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x100e3ca00?, 0x6f2f78484740?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x100ec72e0, 0x6f2f78484700})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/mexcool/simplelogin-cli/internal/api.TestResolveAliasID_EmailInput_Found(0x6f2f78583688)
	/nix/build/nix-6277-3384163101/source/internal/api/client_test.go:122 +0x70
testing.tRunner(0x6f2f78583688, 0x100ec31d0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/mexcool/simplelogin-cli/internal/api	0.036s
FAIL</pre>
