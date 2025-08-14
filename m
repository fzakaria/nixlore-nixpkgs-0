From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Thu, 14 Aug 2025 00:28:08 +0000
Message-ID: <433199.c3186266302@nixpkgs.nixlore.dev>
In-Reply-To: <433199@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#issuecomment-3186266302
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433199`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16952528110

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubernetes-helmPlugins.helm-schema

---

Error logs: `x86_64-darwin`

kubernetes-helmPlugins.helm-schema
<pre>testing.tRunner.func1.2({0x1902340, 0xc0003d49d0})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
panic({0x1902340?, 0xc0003d49d0?})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x19e0f20, 0xc0003bc420})
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/losisin/helm-values-schema-json/v2/pkg.TestHTTPLoader_Error.func1(0xc000316a80)
	/nix/build/nix-build-helm-schema-2.2.1.drv-3364-1680932885/source/pkg/loader_test.go:730 +0xec
testing.tRunner(0xc000316a80, 0xc0003100f0)
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 405
	/nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/losisin/helm-values-schema-json/v2/pkg	1.140s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kubernetes-helmPlugins.helm-schema

---

Error logs: `aarch64-darwin`

kubernetes-helmPlugins.helm-schema
<pre>testing.tRunner.func1.2({0x1053a8220, 0x14000300240})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1737 +0x334
panic({0x1053a8220?, 0x14000300240?})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x105486c20, 0x140003ae3c0})
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/losisin/helm-values-schema-json/v2/pkg.TestHTTPLoader_Error.func1(0x14000314a80)
	/nix/build/nix-build-helm-schema-2.2.1.drv-2878-3271955490/source/pkg/loader_test.go:730 +0xd0
testing.tRunner(0x14000314a80, 0x140003100f0)
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 398
	/nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/losisin/helm-values-schema-json/v2/pkg	0.097s
FAIL</pre>
