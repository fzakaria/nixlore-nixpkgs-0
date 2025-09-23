From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tektoncd-cli: general maintenance
Date: Tue, 23 Sep 2025 15:34:47 +0000
Message-ID: <445561.c3324544163@nixpkgs.nixlore.dev>
In-Reply-To: <445561@nixpkgs.nixlore.dev>
References: <445561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445561#issuecomment-3324544163
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445561`
Commit: [`5a7b37bd329a05caf8d2cd00ce58f0cddf38d10a`](https://github.com/NixOS/nixpkgs/commit/5a7b37bd329a05caf8d2cd00ce58f0cddf38d10a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a7b37bd329a05caf8d2cd00ce58f0cddf38d10a..pull/445561/head))
Merge: [`9e4bfb760dec149d4faf37bab53717a55ae0544f`](https://github.com/NixOS/nixpkgs/commit/9e4bfb760dec149d4faf37bab53717a55ae0544f)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17950803496

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tektoncd-cli

---

Error logs: `x86_64-darwin`

tektoncd-cli
<pre>testing.tRunner.func1.2({0x102ed7100, 0xc00047c6f0})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x102ed7100?, 0xc00047c6f0?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1035e5000, 0xc00047c6a0})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/tektoncd/cli/pkg/bundle.TestWriteAndRead(0xc0005fa1c0)
	/nix/build/nix-5892-1649501288/source/pkg/bundle/remote_test.go:26 +0xce
testing.tRunner(0xc0005fa1c0, 0x1035d4378)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/tektoncd/cli/pkg/bundle	3.988s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tektoncd-cli

---

Error logs: `aarch64-darwin`

tektoncd-cli
<pre>testing.tRunner.func1.2({0x105559000, 0x14000a06040})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x105559000?, 0x14000a06040?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x105c66c80, 0x14000a06000})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/tektoncd/cli/pkg/bundle.TestWriteAndRead(0x14000102e00)
	/nix/build/nix-8107-4012894210/source/pkg/bundle/remote_test.go:26 +0xac
testing.tRunner(0x14000102e00, 0x105c56018)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/tektoncd/cli/pkg/bundle	0.090s
FAIL</pre>
