From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sish: modernize
Date: Wed, 04 Feb 2026 20:37:14 +0000
Message-ID: <486990.c3849625612@nixpkgs.nixlore.dev>
In-Reply-To: <486990@nixpkgs.nixlore.dev>
References: <486990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486990#issuecomment-3849625612
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486990`
Commit: [`4a36753dc42284eb17b3c7c8a1c23c81b7f4f769`](https://github.com/NixOS/nixpkgs/commit/4a36753dc42284eb17b3c7c8a1c23c81b7f4f769) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a36753dc42284eb17b3c7c8a1c23c81b7f4f769..pull/486990/head))
Merge: [`8483ab3df6db29e28773d44d96bf9216b2801f71`](https://github.com/NixOS/nixpkgs/commit/8483ab3df6db29e28773d44d96bf9216b2801f71)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/21687151974

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sish

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sish

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sish

---

Error logs: `x86_64-darwin`

sish
<pre>testing.tRunner.func1.2({0x41a1e00, 0xc0001009e0})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x41a1e00?, 0xc0001009e0?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x429fee0, 0xc000399c80})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/antoniomika/sish/utils.TestAuthenticationKeyRequest(0xc0000828c0)
	/nix/build/nix-5830-3688848582/source/utils/authentication_key_request_test.go:199 +0x63b
testing.tRunner(0xc0000828c0, 0x4296180)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/antoniomika/sish/utils	1.819s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sish

---

Error logs: `aarch64-darwin`

sish
<pre>testing.tRunner.func1.2({0x105830b20, 0x14000041620})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x105830b20?, 0x14000041620?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10592e5c0, 0x140002ba750})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/antoniomika/sish/utils.TestAuthenticationKeyRequest(0x14000003c00)
	/nix/build/nix-11364-1168976707/source/utils/authentication_key_request_test.go:199 +0x4d4
testing.tRunner(0x14000003c00, 0x105924880)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/antoniomika/sish/utils	0.488s
FAIL</pre>
