From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Tue, 16 Sep 2025 20:01:49 +0000
Message-ID: <441759.c3300172338@nixpkgs.nixlore.dev>
In-Reply-To: <441759@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#issuecomment-3300172338
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441759`
Commit: [`061d59f313084afdf4fba29003c807a828cab159`](https://github.com/NixOS/nixpkgs/commit/061d59f313084afdf4fba29003c807a828cab159) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/061d59f313084afdf4fba29003c807a828cab159..pull/441759/head))
Merge: [`1d6d7d14c1a59974eb1ada3e86f912cd93c40eb5`](https://github.com/NixOS/nixpkgs/commit/1d6d7d14c1a59974eb1ada3e86f912cd93c40eb5)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17777329467

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `x86_64-darwin`

mieru
<pre>--- FAIL: TestSocks5Anonymous (0.01s)
panic: net.Listen() failed: listen tcp :0: bind: operation not permitted [recovered, repanicked]

goroutine 19 [running]:
testing.tRunner.func1.2({0x3d84ba0, 0xc00018e020})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3d84ba0?, 0xc00018e020?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
github.com/enfein/mieru/v3/pkg/testtool.NewTestHTTPServer({0xc000111af0, 0x5, 0x5})
	/nix/build/nix-build-mieru-3.19.2.drv-50437-1721319118/source/pkg/testtool/http.go:33 +0x1e5
github.com/enfein/mieru/v3/pkg/socks5.TestSocks5Anonymous(0xc000103500)
	/nix/build/nix-build-mieru-3.19.2.drv-50437-1721319118/source/pkg/socks5/client_test.go:46 +0x54
testing.tRunner(0xc000103500, 0x3e0cd90)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/enfein/mieru/v3/pkg/socks5	0.651s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru

---

Error logs: `aarch64-darwin`

mieru
<pre>--- FAIL: TestSocks5Anonymous (0.00s)
panic: net.Listen() failed: listen tcp :0: bind: operation not permitted [recovered, repanicked]

goroutine 7 [running]:
testing.tRunner.func1.2({0x10253e7e0, 0x14000072b00})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10253e7e0?, 0x14000072b00?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
github.com/enfein/mieru/v3/pkg/testtool.NewTestHTTPServer({0x1400000fd10, 0x5, 0x5})
	/nix/build/nix-build-mieru-3.19.2.drv-12976-3973842762/source/pkg/testtool/http.go:33 +0x1d0
github.com/enfein/mieru/v3/pkg/socks5.TestSocks5Anonymous(0x14000170540)
	/nix/build/nix-build-mieru-3.19.2.drv-12976-3973842762/source/pkg/socks5/client_test.go:46 +0x54
testing.tRunner(0x14000170540, 0x1025c6810)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/enfein/mieru/v3/pkg/socks5	0.024s
FAIL</pre>
