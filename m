From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.12.0 -> 1.13.1
Date: Thu, 29 Jan 2026 22:42:22 +0000
Message-ID: <485159.c3820797130@nixpkgs.nixlore.dev>
In-Reply-To: <485159@nixpkgs.nixlore.dev>
References: <485159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485159#issuecomment-3820797130
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485159`
Commit: [`d2feb65fdd94c0fa450b250e326429e9afded8ee`](https://github.com/NixOS/nixpkgs/commit/d2feb65fdd94c0fa450b250e326429e9afded8ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2feb65fdd94c0fa450b250e326429e9afded8ee..pull/485159/head))
Merge: [`280dbde69b3ee9a83a9e4885eb699a18167cbd87`](https://github.com/NixOS/nixpkgs/commit/280dbde69b3ee9a83a9e4885eb699a18167cbd87)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/21496830870

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qui

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qui

---

Error logs: `x86_64-darwin`

qui
<pre>testing.tRunner.func1.2({0x5ae0300, 0xc000036070})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x5ae0300?, 0xc000036070?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x5b6f9e0, 0xc000076000})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/autobrr/qui/internal/services/arr.TestClient_Ping.func1(0xc000082e00)
	/nix/build/nix-6259-3583265595/source/internal/services/arr/client_test.go:64 +0xce
testing.tRunner(0xc000082e00, 0xc0000d0500)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 34
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/autobrr/qui/internal/services/arr	0.800s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qui

---

Error logs: `aarch64-darwin`

qui
<pre>testing.tRunner.func1.2({0x100af71c0, 0x14000034650})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x100af71c0?, 0x14000034650?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x100b89f40, 0x140001605a0})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/autobrr/qui/internal/services/arr.TestClient_Ping.func1(0x140001a61c0)
	/nix/build/nix-3775-2642125558/source/internal/services/arr/client_test.go:64 +0xb8
testing.tRunner(0x140001a61c0, 0x14000160500)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 8
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/autobrr/qui/internal/services/arr	0.025s
FAIL</pre>
