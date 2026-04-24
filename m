From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oras: 1.3.0 -> 1.3.3
Date: Fri, 24 Apr 2026 14:27:58 +0000
Message-ID: <501585.c4313929748@nixpkgs.nixlore.dev>
In-Reply-To: <501585@nixpkgs.nixlore.dev>
References: <501585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501585#issuecomment-4313929748
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501585`
Commit: [`600da9bbdab1fe2199043f5e4f7debf4b17d5197`](https://github.com/NixOS/nixpkgs/commit/600da9bbdab1fe2199043f5e4f7debf4b17d5197) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/600da9bbdab1fe2199043f5e4f7debf4b17d5197..pull/501585/head))
Merge: [`98d3ca1024f7532e9745d9a898207d15cd6dcabf`](https://github.com/NixOS/nixpkgs/commit/98d3ca1024f7532e9745d9a898207d15cd6dcabf)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/24894383248

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- copacetic
- oras

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- copacetic
- oras

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- copacetic
- oras

---

Error logs: `x86_64-darwin`

oras
<pre>?   	oras.land/oras/cmd/oras/internal/display/status/console	[no test files]
ok  	oras.land/oras/cmd/oras/internal/display/status/progress	0.362s
ok  	oras.land/oras/cmd/oras/internal/display/status/progress/humanize	0.444s
?   	oras.land/oras/cmd/oras/internal/display/status/track	[no test files]
ok  	oras.land/oras/cmd/oras/internal/errors	0.436s
ok  	oras.land/oras/cmd/oras/internal/fileref	0.296s
ok  	oras.land/oras/cmd/oras/internal/manifest	0.327s
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 1 [running]:
net/http/httptest.newLocalListener()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:120
oras.land/oras/cmd/oras/internal/option.TestMain(0x4882b8d2b40)
	/nix/build/nix-4758-2133140892/source/cmd/oras/internal/option/remote_test.go:105 +0x28
main.main()
	_testmain.go:146 +0xa5
FAIL	oras.land/oras/cmd/oras/internal/option	0.640s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- copacetic
- oras

---

Error logs: `aarch64-darwin`

oras
<pre>?   	oras.land/oras/cmd/oras/internal/display/status/console	[no test files]
ok  	oras.land/oras/cmd/oras/internal/display/status/progress	0.007s
ok  	oras.land/oras/cmd/oras/internal/display/status/progress/humanize	0.008s
?   	oras.land/oras/cmd/oras/internal/display/status/track	[no test files]
ok  	oras.land/oras/cmd/oras/internal/errors	0.012s
ok  	oras.land/oras/cmd/oras/internal/fileref	0.007s
ok  	oras.land/oras/cmd/oras/internal/manifest	0.006s
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 1 [running]:
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
oras.land/oras/cmd/oras/internal/option.TestMain(0x21e64401fb80)
	/nix/build/nix-4546-3053552604/source/cmd/oras/internal/option/remote_test.go:105 +0x28
main.main()
	_testmain.go:146 +0x88
FAIL	oras.land/oras/cmd/oras/internal/option	0.027s
FAIL</pre>
