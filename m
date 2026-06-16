From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plakar: 1.0.6 -> 1.1.3
Date: Tue, 16 Jun 2026 20:43:33 +0000
Message-ID: <532041.c4723475952@nixpkgs.nixlore.dev>
In-Reply-To: <532041@nixpkgs.nixlore.dev>
References: <532041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532041#issuecomment-4723475952
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532041`
Commit: [`7b197f14ccfdfbbd489071220c5ab04aadb42214`](https://github.com/NixOS/nixpkgs/commit/7b197f14ccfdfbbd489071220c5ab04aadb42214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b197f14ccfdfbbd489071220c5ab04aadb42214..pull/532041/head))
Merge: [`f66e43b93d9308db38314df140679a2060bb7d18`](https://github.com/NixOS/nixpkgs/commit/f66e43b93d9308db38314df140679a2060bb7d18)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/27645937841

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- plakar

---

plakar
<pre>testing.tRunner.func1()
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3bc4520?, 0xc000200480?})
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3c864a0, 0xc0002089f0})
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/PlakarKorp/plakar/services.newTestConnector(0xc00023e700, {0x3c864a0, 0xc0002089f0}, {0x3a983dc, 0x6})
	/nix/build/nix-7834-3172981720/source/services/services_test.go:16 +0x45
github.com/PlakarKorp/plakar/services.TestGetServicesListSendsAuthAndUserAgent(0xc00023e700)
	/nix/build/nix-7834-3172981720/source/services/services_test.go:52 +0xff
testing.tRunner(0xc00023e700, 0x3c7e650)
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/mv43xdg6g66w8jw3gp9b7i124iy3pyqs-go-1.25.11/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/PlakarKorp/plakar/services	0.793s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- plakar

---

plakar
<pre>testing.tRunner.func1()
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/testing/testing.go:1875 +0x31c
panic({0x100f4b160?, 0x1400003f2f0?})
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x101010260, 0x14000155e30})
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/PlakarKorp/plakar/services.newTestConnector(0x140001781c0, {0x101010260, 0x14000155e30}, {0x100e1516f, 0x6})
	/nix/build/nix-9414-2015814927/source/services/services_test.go:16 +0x40
github.com/PlakarKorp/plakar/services.TestGetServicesListSendsAuthAndUserAgent(0x140001781c0)
	/nix/build/nix-9414-2015814927/source/services/services_test.go:52 +0xcc
testing.tRunner(0x140001781c0, 0x101008430)
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/ddbcn4a5wk9ds6akinh789yqarn3v5ym-go-1.25.11/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/PlakarKorp/plakar/services	0.036s
FAIL</pre>
