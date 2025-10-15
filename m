From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protoc-gen-connect-go: 1.19.0 -> 1.19.1
Date: Wed, 15 Oct 2025 12:40:51 +0000
Message-ID: <451696.c3406217719@nixpkgs.nixlore.dev>
In-Reply-To: <451696@nixpkgs.nixlore.dev>
References: <451696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451696#issuecomment-3406217719
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451696`
Commit: [`5935251faebb6795f2c5054fcd5074ea472d3f90`](https://github.com/NixOS/nixpkgs/commit/5935251faebb6795f2c5054fcd5074ea472d3f90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5935251faebb6795f2c5054fcd5074ea472d3f90..pull/451696/head))
Merge: [`605eef81cb76088a8734c5861182798f03889f92`](https://github.com/NixOS/nixpkgs/commit/605eef81cb76088a8734c5861182798f03889f92)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18528939958

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-connect-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-connect-go

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- protoc-gen-connect-go

---

Error logs: `x86_64-darwin`

protoc-gen-connect-go
<pre>
goroutine 86 [running]:
testing.tRunner.func1.2({0x20b0b80, 0xc0000a1cf0})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1875 +0x35b
panic({0x20b0b80?, 0xc0000a1cf0?})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:119
connectrpc.com/connect_test.TestClientDeadlineHandling(0xc0002b7dc0)
	/nix/build/nix-8786-242931337/source/client_ext_test.go:581 +0xf3
testing.tRunner(0xc0002b7dc0, 0x21c5810)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1997 +0x465
FAIL	connectrpc.com/connect	1.081s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- protoc-gen-connect-go

---

Error logs: `aarch64-darwin`

protoc-gen-connect-go
<pre>
goroutine 71 [running]:
testing.tRunner.func1.2({0x102e85a60, 0x14000182410})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1875 +0x31c
panic({0x102e85a60?, 0x14000182410?})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:119
connectrpc.com/connect_test.TestClientDeadlineHandling(0x140002d6000)
	/nix/build/nix-8693-1540680780/source/client_ext_test.go:581 +0xe4
testing.tRunner(0x140002d6000, 0x102f9a4f0)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1997 +0x364
FAIL	connectrpc.com/connect	0.049s
FAIL</pre>
