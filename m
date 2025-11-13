From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] notary: drop; notation: cleanup
Date: Thu, 13 Nov 2025 15:19:40 +0000
Message-ID: <461273.c3528312401@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273#issuecomment-3528312401
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461273`
Commit: [`c31ee7436ede757d6a82134e65b763df4fb9e9aa`](https://github.com/NixOS/nixpkgs/commit/c31ee7436ede757d6a82134e65b763df4fb9e9aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c31ee7436ede757d6a82134e65b763df4fb9e9aa..pull/461273/head))
Merge: [`61f7ffa19c9132918ba14c4e660da9a476499e61`](https://github.com/NixOS/nixpkgs/commit/61f7ffa19c9132918ba14c4e660da9a476499e61)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/19335967340

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- notation

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- notation

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- notation

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

notation
<pre>testing.tRunner.func1.2({0x58325c0, 0xc000044a00})
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/testing/testing.go:1875 +0x35b
panic({0x58325c0?, 0xc000044a00?})
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x58efbc0, 0xc0000449b0})
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/notaryproject/notation/cmd/notation.TestRegistry_getRemoteRepositoryWithReferrersAPISupported(0xc000224e00)
	/nix/build/nix-7587-3295822996/source/cmd/notation/registry_test.go:29 +0x7d
testing.tRunner(0xc000224e00, 0x58ea808)
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/notaryproject/notation/cmd/notation	1.171s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- notation

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

notation
<pre>testing.tRunner.func1.2({0x104722480, 0x14000183020})
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/testing/testing.go:1875 +0x31c
panic({0x104722480?, 0x14000183020?})
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1047df820, 0x14000182fd0})
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/notaryproject/notation/cmd/notation.TestRegistry_getRemoteRepositoryWithReferrersAPISupported(0x14000194fc0)
	/nix/build/nix-22657-4248580625/source/cmd/notation/registry_test.go:29 +0x74
testing.tRunner(0x14000194fc0, 0x1047da468)
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/notaryproject/notation/cmd/notation	0.036s
FAIL</pre>
