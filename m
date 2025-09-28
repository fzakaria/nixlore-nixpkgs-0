From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-hibp: 1.15.17 -> 1.15.18
Date: Sun, 28 Sep 2025 06:48:09 +0000
Message-ID: <446809.c3342398569@nixpkgs.nixlore.dev>
In-Reply-To: <446809@nixpkgs.nixlore.dev>
References: <446809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446809#issuecomment-3342398569
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446809`
Commit: [`f8b3807502a7b5cbd8699a19bb6382604fd76d09`](https://github.com/NixOS/nixpkgs/commit/f8b3807502a7b5cbd8699a19bb6382604fd76d09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8b3807502a7b5cbd8699a19bb6382604fd76d09..pull/446809/head))
Merge: [`075bd7f5324ea903ee8b7621b8f737bb20e9be8f`](https://github.com/NixOS/nixpkgs/commit/075bd7f5324ea903ee8b7621b8f737bb20e9be8f)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18070620482

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gopass-hibp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gopass-hibp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gopass-hibp

---

Error logs: `x86_64-darwin`

gopass-hibp
<pre>testing.tRunner.func1.2({0x2068b80, 0xc000040ac0})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x2068b80?, 0xc000040ac0?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x2155bc0, 0xc000040a80})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/gopasspw/gopass-hibp.TestHIBPAPI(0xc000082c40)
	/nix/build/nix-41470-3385376046/source/hibp_test.go:111 +0x299
testing.tRunner(0xc000082c40, 0x214ef00)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/gopasspw/gopass-hibp	0.781s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gopass-hibp

---

Error logs: `aarch64-darwin`

gopass-hibp
<pre>testing.tRunner.func1.2({0x1009f5a80, 0x14000115780})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1009f5a80?, 0x14000115780?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x100ae2840, 0x14000115740})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/gopasspw/gopass-hibp.TestHIBPAPI(0x1400012ae00)
	/nix/build/nix-57772-1561433995/source/hibp_test.go:111 +0x23c
testing.tRunner(0x1400012ae00, 0x100adbba0)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/gopasspw/gopass-hibp	0.038s
FAIL</pre>
