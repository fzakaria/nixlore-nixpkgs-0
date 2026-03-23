From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Mon, 23 Mar 2026 13:49:16 +0000
Message-ID: <498876.c4110751388@nixpkgs.nixlore.dev>
In-Reply-To: <498876@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#issuecomment-4110751388
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498876`
Commit: [`fdf3bf17976a67c7eb11c3bbd0848b562cdb4a29`](https://github.com/NixOS/nixpkgs/commit/fdf3bf17976a67c7eb11c3bbd0848b562cdb4a29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdf3bf17976a67c7eb11c3bbd0848b562cdb4a29..pull/498876/head))
Merge: [`a386aa12826144566aae49d7872eddc22774e688`](https://github.com/NixOS/nixpkgs/commit/a386aa12826144566aae49d7872eddc22774e688)

Logs: https://github.com/Videl/nixpkgs-review-gha/actions/runs/23440175194

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beads

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beads

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beads

---

Error logs: `x86_64-darwin`

beads
<pre>testing.tRunner.func1.2({0x7ad5340, 0x29921229fa60})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:1977 +0x349
panic({0x7ad5340?, 0x29921229fa60?})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x7dc1880, 0x29921229f9f0})
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/steveyegge/beads/cmd/bd.TestLinearClientFetchIssues(0x2992128f3688)
	/nix/build/nix-9494-1305170934/source/cmd/bd/linear_test.go:1106 +0xe5
testing.tRunner(0x2992128f3688, 0x7dad620)
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/yv6jj27racylbfjw6a1cdr91ndxbgyf6-go-1.26.1/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/steveyegge/beads/cmd/bd	42.352s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beads

---

Error logs: `aarch64-darwin`

beads
<pre>testing.tRunner.func1.2({0x104dd1240, 0x3a2a5a438880})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:1977 +0x318
panic({0x104dd1240?, 0x3a2a5a438880?})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1050bd5e0, 0x3a2a5a438850})
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/steveyegge/beads/cmd/bd.TestLinearClientFetchIssues(0x3a2a5a856908)
	/nix/build/nix-3115-2271847797/source/cmd/bd/linear_test.go:1106 +0xcc
testing.tRunner(0x3a2a5a856908, 0x1050a93c0)
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/kh43nhaz1qcpwws2xq805lrmwpmn9i3k-go-1.26.1/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/steveyegge/beads/cmd/bd	7.888s
FAIL</pre>
