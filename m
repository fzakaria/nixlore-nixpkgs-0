From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 12:39:47 +0000
Message-ID: <444178.c3312043514@nixpkgs.nixlore.dev>
In-Reply-To: <444178@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178#issuecomment-3312043514
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444178`
Commit: [`2d485c20ee3b1d0f8f09566140eedddb03c75c6b`](https://github.com/NixOS/nixpkgs/commit/2d485c20ee3b1d0f8f09566140eedddb03c75c6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d485c20ee3b1d0f8f09566140eedddb03c75c6b..pull/444178/head))
Merge: [`48de9941f2493184f67532321e151374692ff0ae`](https://github.com/NixOS/nixpkgs/commit/48de9941f2493184f67532321e151374692ff0ae)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17857483519

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmuxai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmuxai

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tmuxai

---

Error logs: `x86_64-darwin`

tmuxai
<pre>testing.tRunner.func1.2({0x3d194a0, 0xc000284040})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3d194a0?, 0xc000284040?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3dbd300, 0xc00023e930})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/alvinunreal/tmuxai/internal.TestAzureOpenAIEndpoint(0xc0002681c0)
	/nix/build/nix-build-tmuxai-1.1.1.drv-18728-3367268123/source/internal/ai_client_test.go:13 +0x7d
testing.tRunner(0xc0002681c0, 0x3db7e70)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/alvinunreal/tmuxai/internal	0.807s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tmuxai

---

Error logs: `aarch64-darwin`

tmuxai
<pre>testing.tRunner.func1.2({0x10161a380, 0x140001be980})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10161a380?, 0x140001be980?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1016bdf80, 0x140001be930})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/alvinunreal/tmuxai/internal.TestAzureOpenAIEndpoint(0x140001e6000)
	/nix/build/nix-build-tmuxai-1.1.1.drv-16791-2582230269/source/internal/ai_client_test.go:13 +0x74
testing.tRunner(0x140001e6000, 0x1016b8af0)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/alvinunreal/tmuxai/internal	0.039s
FAIL</pre>
