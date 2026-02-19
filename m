From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: 2.9.1 -> 2.11.0
Date: Thu, 19 Feb 2026 18:46:39 +0000
Message-ID: <492171.r3827830594@nixpkgs.nixlore.dev>
In-Reply-To: <492171@nixpkgs.nixlore.dev>
References: <492171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492171#pullrequestreview-3827830594
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492171](https://github.com/NixOS/nixpkgs/pull/492171)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492171`
Commit: [`722ba7c6c13bb00a08d00e1a4c5f36d6806ae703`](https://github.com/NixOS/nixpkgs/commit/722ba7c6c13bb00a08d00e1a4c5f36d6806ae703) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/722ba7c6c13bb00a08d00e1a4c5f36d6806ae703..pull/492171/head))
Merge: [`7f6d5b46467819a25c1dce41891eb23d0183eed3`](https://github.com/NixOS/nixpkgs/commit/7f6d5b46467819a25c1dce41891eb23d0183eed3)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22191785016

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- forgejo-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- forgejo-mcp

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- forgejo-mcp

---

Error logs: `x86_64-darwin`

forgejo-mcp
<pre>testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x21077e0?, 0xc000042970?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x21aa300, 0xc000075080})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
codeberg.org/goern/forgejo-mcp/v2/operation/actions.setupDispatchMockServer(0xc000003dc0, 0xcc)
	/nix/build/nix-5875-3642918862/source/operation/actions/actions_test.go:30 +0xb9
codeberg.org/goern/forgejo-mcp/v2/operation/actions.TestDispatchWorkflowFn_Success(0xc000003dc0)
	/nix/build/nix-5875-3642918862/source/operation/actions/actions_test.go:51 +0x3e
testing.tRunner(0xc000003dc0, 0x21a5a08)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	codeberg.org/goern/forgejo-mcp/v2/operation/actions	0.797s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- forgejo-mcp

---

Error logs: `aarch64-darwin`

forgejo-mcp
<pre>testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1048e16c0?, 0x14000040970?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104983f60, 0x14000073080})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
codeberg.org/goern/forgejo-mcp/v2/operation/actions.setupDispatchMockServer(0x14000003c00, 0xcc)
	/nix/build/nix-6384-3967454098/source/operation/actions/actions_test.go:30 +0xa8
codeberg.org/goern/forgejo-mcp/v2/operation/actions.TestDispatchWorkflowFn_Success(0x14000003c00)
	/nix/build/nix-6384-3967454098/source/operation/actions/actions_test.go:51 +0x34
testing.tRunner(0x14000003c00, 0x10497f688)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	codeberg.org/goern/forgejo-mcp/v2/operation/actions	0.038s
FAIL</pre>

Try using   `__darwinAllowLocalNetworking = true;`. It might just do the trick
