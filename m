From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_miniflux:_2.2.18_=E2=86=92_2.2.19?=
Date: Sun, 05 Apr 2026 17:32:54 +0000
Message-ID: <507004.c4189240347@nixpkgs.nixlore.dev>
In-Reply-To: <507004@nixpkgs.nixlore.dev>
References: <507004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507004#issuecomment-4189240347
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507004`
Commit: [`7dafcefb8e8d1d0f8dcf0d972574c36ad2d63df8`](https://github.com/NixOS/nixpkgs/commit/7dafcefb8e8d1d0f8dcf0d972574c36ad2d63df8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7dafcefb8e8d1d0f8dcf0d972574c36ad2d63df8..pull/507004/head))
Merge: [`0b5bdbc4a8c0ef02ee0503067f6e656bb6c30c9f`](https://github.com/NixOS/nixpkgs/commit/0b5bdbc4a8c0ef02ee0503067f6e656bb6c30c9f)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/24006626124

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniflux

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- miniflux

---

Error logs: `x86_64-darwin`

miniflux
<pre>testing.tRunner.func1.2({0x1829c20, 0x2126da8ec400})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1977 +0x349
panic({0x1829c20?, 0x2126da8ec400?})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x18af560, 0x18abbe0})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x25
miniflux.app/v2/internal/http/client.TestNewClientWithoutBlockingPrivateNetworks(0x2126da96c488)
	/nix/build/nix-3810-2207479755/source/internal/http/client/client_test.go:16 +0x45
testing.tRunner(0x2126da96c488, 0x18abb38)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	miniflux.app/v2/internal/http/client	0.490s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- miniflux

---

Error logs: `aarch64-darwin`

miniflux
<pre>testing.tRunner.func1.2({0x10259aaa0, 0x171262ec83d0})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1977 +0x318
panic({0x10259aaa0?, 0x171262ec83d0?})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1026200c0, 0x10261c740})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x28
miniflux.app/v2/internal/http/client.TestNewClientWithoutBlockingPrivateNetworks(0x171262f38488)
	/nix/build/nix-18382-446467053/source/internal/http/client/client_test.go:16 +0x3c
testing.tRunner(0x171262f38488, 0x10261c698)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	miniflux.app/v2/internal/http/client	0.014s
FAIL</pre>
