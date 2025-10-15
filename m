From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protoc-gen-connect-go: 1.19.0 -> 1.19.1
Date: Wed, 15 Oct 2025 13:13:56 +0000
Message-ID: <451696.c3406397439@nixpkgs.nixlore.dev>
In-Reply-To: <451696@nixpkgs.nixlore.dev>
References: <451696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451696#issuecomment-3406397439
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451696`
Commit: [`5935251faebb6795f2c5054fcd5074ea472d3f90`](https://github.com/NixOS/nixpkgs/commit/5935251faebb6795f2c5054fcd5074ea472d3f90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5935251faebb6795f2c5054fcd5074ea472d3f90..pull/451696/head))
Merge: [`ae9169bca7f72d4f399432b2ea81ccc9e8e9de62`](https://github.com/NixOS/nixpkgs/commit/ae9169bca7f72d4f399432b2ea81ccc9e8e9de62)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18527717304

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-connect-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-connect-go

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protoc-gen-connect-go

---

Error logs: `x86_64-darwin`

protoc-gen-connect-go
<pre>
goroutine 71 [running]:
testing.tRunner.func1.2({0x5e9db80, 0xc000200820})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1875 +0x35b
panic({0x5e9db80?, 0xc000200820?})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:119
connectrpc.com/connect_test.TestClientDeadlineHandling(0xc0001d6000)
	/nix/build/nix-6241-194840068/source/client_ext_test.go:581 +0xf3
testing.tRunner(0xc0001d6000, 0x5fb2810)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1997 +0x465
FAIL	connectrpc.com/connect	0.928s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- protoc-gen-connect-go

---

Error logs: `aarch64-darwin`

protoc-gen-connect-go
<pre>
goroutine 25 [running]:
testing.tRunner.func1.2({0x102a6da60, 0x140002e89c0})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1875 +0x31c
panic({0x102a6da60?, 0x140002e89c0?})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:119
connectrpc.com/connect.TestHTTPCallGetBody(0x140001ff6c0)
	/nix/build/nix-7197-904911627/source/duplex_http_call_test.go:42 +0x30
testing.tRunner(0x140001ff6c0, 0x102b82438)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1997 +0x364
FAIL	connectrpc.com/connect	0.053s
FAIL</pre>
