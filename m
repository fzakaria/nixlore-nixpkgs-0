From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.2.3 -> 0.2.4
Date: Sat, 24 Jan 2026 04:20:23 +0000
Message-ID: <483263.c3793756587@nixpkgs.nixlore.dev>
In-Reply-To: <483263@nixpkgs.nixlore.dev>
References: <483263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483263#issuecomment-3793756587
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483263`
Commit: [`94f0a9c2c39ba018c12931fd9b4d3eb2078f8456`](https://github.com/NixOS/nixpkgs/commit/94f0a9c2c39ba018c12931fd9b4d3eb2078f8456) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94f0a9c2c39ba018c12931fd9b4d3eb2078f8456..pull/483263/head))
Merge: [`9ffb1c16fb93f97b394314a7f2a90b63b454db1a`](https://github.com/NixOS/nixpkgs/commit/9ffb1c16fb93f97b394314a7f2a90b63b454db1a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21308812748

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- owncast

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- owncast

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- owncast

---

Error logs: `x86_64-darwin`

owncast
<pre>testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1047ed440?, 0xc0003406e0?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1048e5460, 0xc0003406a0})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/owncast/owncast/core/webhooks.checkPayload(0xc0000a7340, {0x1046da33a, 0x4}, 0xc0000dff30, {0x10470221c, 0x28a})
	/nix/build/nix-5716-1516850573/source/core/webhooks/webhooks_test.go:332 +0xbd
github.com/owncast/owncast/core/webhooks.TestSendChatEvent(0xc0000a7340)
	/nix/build/nix-5716-1516850573/source/core/webhooks/chat_test.go:32 +0x205
testing.tRunner(0xc0000a7340, 0x1048e06a8)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/owncast/owncast/core/webhooks	0.855s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- owncast

---

Error logs: `aarch64-darwin`

owncast
<pre>testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x102be3aa0?, 0x1400011a6a0?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102cdb840, 0x1400011a660})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/owncast/owncast/core/webhooks.checkPayload(0x14000103880, {0x102ad0bf9, 0x4}, 0x140000d7f28, {0x102af8b0c, 0x28a})
	/nix/build/nix-6032-3716573964/source/core/webhooks/webhooks_test.go:332 +0xa4
github.com/owncast/owncast/core/webhooks.TestSendChatEvent(0x14000103880)
	/nix/build/nix-6032-3716573964/source/core/webhooks/chat_test.go:32 +0x170
testing.tRunner(0x14000103880, 0x102cd6aa8)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/owncast/owncast/core/webhooks	0.116s
FAIL</pre>
