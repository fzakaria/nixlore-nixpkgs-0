From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 1.21.5 -> 1.25.0, add update script
Date: Tue, 24 Mar 2026 08:48:21 +0000
Message-ID: <502915.c4116412927@nixpkgs.nixlore.dev>
In-Reply-To: <502915@nixpkgs.nixlore.dev>
References: <502915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502915#issuecomment-4116412927
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502915`
Commit: [`7f804aa4bc591a6d93c2a9e05ab794f3d707eb2a`](https://github.com/NixOS/nixpkgs/commit/7f804aa4bc591a6d93c2a9e05ab794f3d707eb2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f804aa4bc591a6d93c2a9e05ab794f3d707eb2a..pull/502915/head))
Merge: [`9ed89ffb8d93c21ac25baee4d70d9f4fd15cafc8`](https://github.com/NixOS/nixpkgs/commit/9ed89ffb8d93c21ac25baee4d70d9f4fd15cafc8)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/23480416520

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cliamp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cliamp

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cliamp

---

Error logs: `x86_64-darwin`

cliamp
<pre>testing.tRunner.func1.2({0x1011d0fc0, 0x18408259d780})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1977 +0x349
panic({0x1011d0fc0?, 0x18408259d780?})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1012e3340, 0x18408259d740})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x25
cliamp/resolve.TestRemoteResolvesXiaoyuzhouEpisodeHTML(0x1840826f2d88)
	/nix/build/nix-4683-2660969673/source/resolve/resolve_test.go:32 +0x85
testing.tRunner(0x1840826f2d88, 0x1012db5a8)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	cliamp/resolve	1.194s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cliamp

---

Error logs: `aarch64-darwin`

cliamp
<pre>testing.tRunner.func1.2({0x103576ec0, 0x9ca0e377740})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1977 +0x318
panic({0x103576ec0?, 0x9ca0e377740?})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x103689060, 0x9ca0e377700})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x28
cliamp/resolve.TestRemoteResolvesXiaoyuzhouEpisodeHTML(0x9ca0e44ed88)
	/nix/build/nix-4191-1156477907/source/resolve/resolve_test.go:32 +0x78
testing.tRunner(0x9ca0e44ed88, 0x1036812e8)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	cliamp/resolve	0.048s
FAIL</pre>
