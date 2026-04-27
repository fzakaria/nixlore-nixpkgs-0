From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grype: 0.108.0 -> 0.111.1
Date: Mon, 27 Apr 2026 12:45:17 +0000
Message-ID: <513995.c4327062438@nixpkgs.nixlore.dev>
In-Reply-To: <513995@nixpkgs.nixlore.dev>
References: <513995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513995#issuecomment-4327062438
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513995`
Commit: [`d482be0f6a0fe386630bc67e72f7251f1acf7da4`](https://github.com/NixOS/nixpkgs/commit/d482be0f6a0fe386630bc67e72f7251f1acf7da4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d482be0f6a0fe386630bc67e72f7251f1acf7da4..pull/513995/head))
Merge: [`dc2f797423a2d1eb85dbcd1abc1f42ace5d93d17`](https://github.com/NixOS/nixpkgs/commit/dc2f797423a2d1eb85dbcd1abc1f42ace5d93d17)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/24995135965

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>testing.tRunner.func1.2({0x108466300, 0x7b5d5f2ad20})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1977 +0x349
panic({0x108466300?, 0x7b5d5f2ad20?})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x108a65220, 0x7b5d58e8e40})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0x7b5d5ddcd88)
	/nix/build/nix-4556-1590460548/source/cmd/grype/cli/commands/db_list_test.go:45 +0xd0
testing.tRunner(0x7b5d5ddcd88, 0x108a50378)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 40
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	3.655s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>testing.tRunner.func1.2({0x1049f6e20, 0x511f2e52910})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x1049f6e20?, 0x511f2e52910?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x104ff8fc0, 0x511f2ce4000})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0x511f2dc8fc8)
	/nix/build/nix-13539-1904422934/source/cmd/grype/cli/commands/db_list_test.go:45 +0xb4
testing.tRunner(0x511f2dc8fc8, 0x104fe4118)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 14
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	0.069s
FAIL</pre>
