From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auth0-cli: 1.20.0 -> 1.20.1
Date: Thu, 25 Sep 2025 17:06:05 +0000
Message-ID: <446059.c3335110155@nixpkgs.nixlore.dev>
In-Reply-To: <446059@nixpkgs.nixlore.dev>
References: <446059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446059#issuecomment-3335110155
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446059`
Commit: [`530f1a65b4a49d68da0f78318ee6b8320ba2f233`](https://github.com/NixOS/nixpkgs/commit/530f1a65b4a49d68da0f78318ee6b8320ba2f233) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/530f1a65b4a49d68da0f78318ee6b8320ba2f233..pull/446059/head))
Merge: [`c61c54164820e2889827d5b2f15ba8a702fe71ea`](https://github.com/NixOS/nixpkgs/commit/c61c54164820e2889827d5b2f15ba8a702fe71ea)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18014775621

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- auth0-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- auth0-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- auth0-cli

---

Error logs: `x86_64-darwin`

auth0-cli
<pre>testing.tRunner.func1.2({0x5dbdee0, 0xc000186030})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x5dbdee0?, 0xc000186030?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewTLSServer({0x5e4fe80, 0xc000184000})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:191 +0x25
github.com/auth0/auth0-cli/internal/auth.TestWaitUntilUserLogsIn.func1(0xc00016e1c0)
	/nix/build/nix-8104-1975918616/source/internal/auth/auth_test.go:35 +0xca
testing.tRunner(0xc00016e1c0, 0xc000144370)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 7
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/auth0/auth0-cli/internal/auth	0.526s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- auth0-cli

---

Error logs: `aarch64-darwin`

auth0-cli
<pre>testing.tRunner.func1.2({0x1048dada0, 0x140000aa630})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1048dada0?, 0x140000aa630?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewTLSServer({0x10496cae0, 0x140000a9cb0})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:191 +0x28
github.com/auth0/auth0-cli/internal/auth.TestWaitUntilUserLogsIn.func1(0x1400008afc0)
	/nix/build/nix-6745-915135190/source/internal/auth/auth_test.go:35 +0xa4
testing.tRunner(0x1400008afc0, 0x140000fc370)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 19
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/auth0/auth0-cli/internal/auth	0.030s
FAIL</pre>
