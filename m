From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render-cli: init at 2.1.5
Date: Fri, 26 Sep 2025 06:53:54 +0000
Message-ID: <440196.c3337033525@nixpkgs.nixlore.dev>
In-Reply-To: <440196@nixpkgs.nixlore.dev>
References: <440196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440196#issuecomment-3337033525
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440196`
Commit: [`a50bfb2d16940bd1d626ef76d5691df6f76e6c33`](https://github.com/NixOS/nixpkgs/commit/a50bfb2d16940bd1d626ef76d5691df6f76e6c33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a50bfb2d16940bd1d626ef76d5691df6f76e6c33..pull/440196/head))
Merge: [`a480c9af42cf5e972cd644ec35bfd0df14d88f2e`](https://github.com/NixOS/nixpkgs/commit/a480c9af42cf5e972cd644ec35bfd0df14d88f2e)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18030151470

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- render-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- render-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- render-cli

---

Error logs: `x86_64-darwin`

render-cli
<pre>testing.tRunner.func1.2({0x3c1dac0, 0xc000032740})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3c1dac0?, 0xc000032740?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3ca5a80, 0xc0000326e0})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/render-oss/cli/pkg/client/oauth_test.TestClient_CreateGrant(0xc000003dc0)
	/nix/build/nix-12505-2350577664/source/pkg/client/oauth/oauth_test.go:17 +0x65
testing.tRunner(0xc000003dc0, 0x3ca1ac0)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/render-oss/cli/pkg/client/oauth	0.500s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- render-cli

---

Error logs: `aarch64-darwin`

render-cli
<pre>testing.tRunner.func1.2({0x10265f980, 0x14000030740})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10265f980?, 0x14000030740?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1026e76e0, 0x140000306e0})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/render-oss/cli/pkg/client/oauth_test.TestClient_CreateGrant(0x14000003c00)
	/nix/build/nix-10752-2628662504/source/pkg/client/oauth/oauth_test.go:17 +0x68
testing.tRunner(0x14000003c00, 0x1026e3720)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/render-oss/cli/pkg/client/oauth	0.020s
FAIL</pre>
