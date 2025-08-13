From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notation: unpin go1.23
Date: Wed, 13 Aug 2025 04:28:10 +0000
Message-ID: <433266.r3113886824@nixpkgs.nixlore.dev>
In-Reply-To: <433266@nixpkgs.nixlore.dev>
References: <433266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433266#pullrequestreview-3113886824
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change appears to be required for updating to version 2.0.0 or later.

https://github.com/notaryproject/notation/commit/077ae08c98205a5752ac2e8db2b4339aa94f1bca

---

(When enabled sandbox mode on darwin, some upstream tests fail)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433266`
Commit: `a7c966447a5b095721f6a3e507d568c9a6b16a5f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- notation

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- notation

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- notation

---

Error logs: `x86_64-darwin`

notation
<pre>testing.tRunner.func1.2({0x89f02a0, 0xc0000421e0})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x89f02a0?, 0xc0000421e0?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x8aa9c20, 0xc000042190})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/notaryproject/notation/cmd/notation.TestRegistry_getRemoteRepositoryWithReferrersAPISupported(0xc000003c00)
	/nix/var/nix/builds/nix-build-notation-1.3.2.drv-3303-1045166746/source/cmd/notation/registry_test.go:29 +0x7d
testing.tRunner(0xc000003c00, 0x8aa5028)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/notaryproject/notation/cmd/notation	0.033s
FAIL</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- notation

---

Error logs: `aarch64-darwin`

notation
<pre>testing.tRunner.func1.2({0x100c01160, 0x140002841a0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x100c01160?, 0x140002841a0?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x100cba880, 0x14000284150})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/notaryproject/notation/cmd/notation.TestRegistry_getRemoteRepositoryWithReferrersAPISupported(0x14000280380)
	/nix/var/nix/builds/nix-build-notation-1.3.2.drv-2823-3223693573/source/cmd/notation/registry_test.go:29 +0x74
testing.tRunner(0x14000280380, 0x100cb5c88)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/notaryproject/notation/cmd/notation	0.036s
FAIL</pre>

Reviewed-by: kachick <kachick@users.noreply.github.com>
