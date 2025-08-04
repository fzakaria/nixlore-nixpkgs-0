From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.11.0 -> 1.12.0
Date: Mon, 04 Aug 2025 21:07:15 +0000
Message-ID: <431021.c3152409020@nixpkgs.nixlore.dev>
In-Reply-To: <431021@nixpkgs.nixlore.dev>
References: <431021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431021#issuecomment-3152409020
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431021`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16733935287

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- chirpstack-concentratord
- crush
- gcalcli
- gcalcli.dist
- kcl
- mdwatch
- mlv-app
- nix-update
- nix-update.dist
- sus-compiler

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- chirpstack-concentratord
- crush
- gcalcli
- gcalcli.dist
- kcl
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- crush

  :white_check_mark: 7 packages built:

- gcalcli
- gcalcli.dist
- kcl
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler

---

Error logs: `x86_64-darwin`

crush
<pre>testing.tRunner.func1.2({0x5d773a0, 0xc000034580})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x5d773a0?, 0xc000034580?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x5df99c0, 0x5df6260})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/charmbracelet/crush/internal/log.TestHTTPRoundTripLogger(0xc000003a40)
	/nix/build/nix-build-crush-0.2.1.drv-4056-1178943280/source/internal/log/http_test.go:12 +0x46
testing.tRunner(0xc000003a40, 0x5df61d0)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/charmbracelet/crush/internal/log	0.505s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- crush

  :white_check_mark: 7 packages built:

- gcalcli
- gcalcli.dist
- kcl
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler

---

Error logs: `aarch64-darwin`

crush
<pre>testing.tRunner.func1.2({0x102795280, 0x14000184520})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x102795280?, 0x14000184520?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x102817640, 0x102813ee0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/charmbracelet/crush/internal/log.TestHTTPRoundTripLogger(0x14000190540)
	/nix/build/nix-build-crush-0.2.1.drv-4329-524692429/source/internal/log/http_test.go:12 +0x44
testing.tRunner(0x14000190540, 0x102813e50)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/charmbracelet/crush/internal/log	0.026s
FAIL</pre>
