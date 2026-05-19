From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix Darwin build
Date: Tue, 19 May 2026 21:52:25 +0000
Message-ID: <522076.c4492360196@nixpkgs.nixlore.dev>
In-Reply-To: <522076@nixpkgs.nixlore.dev>
References: <522076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522076#issuecomment-4492360196
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522076`
Commit: [`aad8176d296817daec33ce7ea151e2b11db76a43`](https://github.com/NixOS/nixpkgs/commit/aad8176d296817daec33ce7ea151e2b11db76a43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aad8176d296817daec33ce7ea151e2b11db76a43..pull/522076/head))
Merge: [`6d85f3c0853a08366cc1a089def9ae0b5936061f`](https://github.com/NixOS/nixpkgs/commit/6d85f3c0853a08366cc1a089def9ae0b5936061f)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26126992480

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beszel

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>testing.tRunner.func1.2({0x1d37d80, 0x2a7649cc29d0})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1977 +0x349
panic({0x1d37d80?, 0x2a7649cc29d0?})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1e09a20, 0x2a764a0972d0})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/henrygd/beszel/agent.TestCheckDockerVersion.func1(0x2a7649fc8248)
	/nix/build/nix-6911-525105385/source/agent/docker_test.go:595 +0x125
testing.tRunner(0x2a7649fc8248, 0x2a7649d96060)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 56
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/henrygd/beszel/agent	1.180s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beszel

---

beszel
<pre>testing.tRunner.func1.2({0x102f42480, 0x57bba5c94080})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x102f42480?, 0x57bba5c94080?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x103016280, 0x57bba5dacfc0})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/henrygd/beszel/agent.TestCheckDockerVersion.func1(0x57bba5bd4008)
	/nix/build/nix-14910-4031828204/source/agent/docker_test.go:595 +0xdc
testing.tRunner(0x57bba5bd4008, 0x57bba5cc00c0)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 358
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/henrygd/beszel/agent	0.083s
FAIL</pre>
