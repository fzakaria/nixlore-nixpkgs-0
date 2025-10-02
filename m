From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.37.1 -> 1.37.2
Date: Thu, 02 Oct 2025 12:08:27 +0000
Message-ID: <447871.c3360886379@nixpkgs.nixlore.dev>
In-Reply-To: <447871@nixpkgs.nixlore.dev>
References: <447871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447871#issuecomment-3360886379
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447871`
Commit: [`f12f0fe39f7e2025b3cd614ffe80a50dfd4e4c8c`](https://github.com/NixOS/nixpkgs/commit/f12f0fe39f7e2025b3cd614ffe80a50dfd4e4c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f12f0fe39f7e2025b3cd614ffe80a50dfd4e4c8c..pull/447871/head))
Merge: [`8f06151243990a670c4cc3a0d26840d53194a6ff`](https://github.com/NixOS/nixpkgs/commit/8f06151243990a670c4cc3a0d26840d53194a6ff)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18192127037

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `x86_64-darwin`

stripe-cli
<pre>testing.tRunner.func1.2({0x1037c7920, 0xc000059400})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1037c7920?, 0xc000059400?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1038d75a0, 0xc0000593c0})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/stripe/stripe-cli/pkg/cmd/resource.TestRunEventsResendCmd(0xc0001a8700)
	/nix/build/nix-10443-2503395062/source/pkg/cmd/resource/events_resend_test.go:19 +0x85
testing.tRunner(0xc0001a8700, 0x1038d0b20)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/stripe/stripe-cli/pkg/cmd/resource	0.962s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `aarch64-darwin`

stripe-cli
<pre>testing.tRunner.func1.2({0x10126c800, 0x14000057400})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10126c800?, 0x14000057400?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10137c200, 0x140000573c0})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/stripe/stripe-cli/pkg/cmd/resource.TestRunEventsResendCmd(0x140001bc540)
	/nix/build/nix-4343-668101362/source/pkg/cmd/resource/events_resend_test.go:19 +0x78
testing.tRunner(0x140001bc540, 0x1013757a0)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/stripe/stripe-cli/pkg/cmd/resource	0.037s
FAIL</pre>
