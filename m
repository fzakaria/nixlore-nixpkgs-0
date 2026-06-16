From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha-theme-user: 2.0.1 -> 2.2.1; switch to pnpm
Date: Tue, 16 Jun 2026 07:27:32 +0000
Message-ID: <532196.c4716025444@nixpkgs.nixlore.dev>
In-Reply-To: <532196@nixpkgs.nixlore.dev>
References: <532196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532196#issuecomment-4716025444
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532196`
Commit: `6f61925601a92f0112fa3c1f6de202bc37f3a599`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nezha

  :white_check_mark: 1 package built:

- nezha-theme-user

---

nezha
<pre>testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x10693a980?, 0x660367dcbd80?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x106bd4d80, 0x660366ed1340})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/nezhahq/nezha/cmd/dashboard/controller.setupOptionalAuthRouter(0x660367d14488, {0x64?, 0x660366e67f40?})
	/nix/var/nix/builds/nix-45318-571246364/source/cmd/dashboard/controller/api_token_optional_scope_test.go:31 +0x270
github.com/nezhahq/nezha/cmd/dashboard/controller.TestOptionalAuth_PATWithoutScopeIsDenied(0x660367d14488)
	/nix/var/nix/builds/nix-45318-571246364/source/cmd/dashboard/controller/api_token_optional_scope_test.go:42 +0x7c
testing.tRunner(0x660367d14488, 0x106bc1a70)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/nezhahq/nezha/cmd/dashboard/controller	1.372s
FAIL</pre>
