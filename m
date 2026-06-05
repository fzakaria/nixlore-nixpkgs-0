From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mo-viewer: init at 1.6.1
Date: Fri, 05 Jun 2026 14:03:40 +0000
Message-ID: <528423.c4632427352@nixpkgs.nixlore.dev>
In-Reply-To: <528423@nixpkgs.nixlore.dev>
References: <528423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528423#issuecomment-4632427352
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528423`
Commit: [`d3703dce51d6b9e545eb40343f9fb5bdffcb7966`](https://github.com/NixOS/nixpkgs/commit/d3703dce51d6b9e545eb40343f9fb5bdffcb7966) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3703dce51d6b9e545eb40343f9fb5bdffcb7966..pull/528423/head))
Merge: [`78085d0d082a5b231367c2ec66e7a6cb88a7ec77`](https://github.com/NixOS/nixpkgs/commit/78085d0d082a5b231367c2ec66e7a6cb88a7ec77)

Logs: https://github.com/ryota2357/nixpkgs-review-gha/actions/runs/27019027428

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mo-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mo-viewer

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mo-viewer

---

mo-viewer
<pre>testing.tRunner.func1.2({0x69b9fc0, 0x78e45c8a1f0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x69b9fc0?, 0x78e45c8a1f0?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x6a5b700, 0x78e45c98120})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/k1LoW/mo/cmd.TestResolveUnwatchArgs_RecursiveDirectory(0x78e45c94908)
	/nix/build/nix-7877-2322805447/source/cmd/root_test.go:233 +0x9a
testing.tRunner(0x78e45c94908, 0x6a56ba0)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/k1LoW/mo/cmd	0.793s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mo-viewer

---

mo-viewer
<pre>testing.tRunner.func1.2({0x105d78140, 0x62b2af58c980})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x105d78140?, 0x62b2af58c980?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x105e1a980, 0x62b2af560510})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/k1LoW/mo/cmd.TestResolveUnwatchArgs_RecursiveDirectory(0x62b2af6de488)
	/nix/build/nix-5471-1555735355/source/cmd/root_test.go:233 +0x90
testing.tRunner(0x62b2af6de488, 0x105e15dc0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/k1LoW/mo/cmd	0.038s
FAIL</pre>
