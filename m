From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.41.1 -> 0.42.0
Date: Mon, 25 Aug 2025 13:10:23 +0000
Message-ID: <435824.c3220213022@nixpkgs.nixlore.dev>
In-Reply-To: <435824@nixpkgs.nixlore.dev>
References: <435824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435824#issuecomment-3220213022
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435824`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17209407220

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tektoncd-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tektoncd-cli

---

Error logs: `x86_64-darwin`

tektoncd-cli
<pre>testing.tRunner.func1.2({0x1054e2d40, 0xc0003d1c60})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1737 +0x35e
panic({0x1054e2d40?, 0xc0003d1c60?})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x105becee0, 0xc0003d1c10})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/tektoncd/cli/pkg/bundle.TestWriteAndRead(0xc00044afc0)
	/nix/build/nix-build-tektoncd-cli-0.42.0.drv-3562-2548355978/source/pkg/bundle/remote_test.go:26 +0xce
testing.tRunner(0xc00044afc0, 0x105bdd4d8)
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/tektoncd/cli/pkg/bundle	5.333s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tektoncd-cli

---

Error logs: `aarch64-darwin`

tektoncd-cli
<pre>testing.tRunner.func1.2({0x106bfbc20, 0x140006fd2b0})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1737 +0x334
panic({0x106bfbc20?, 0x140006fd2b0?})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x107305b60, 0x140006fd110})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/tektoncd/cli/pkg/bundle.TestWriteAndRead(0x140004b4a80)
	/nix/build/nix-build-tektoncd-cli-0.42.0.drv-2795-1278136077/source/pkg/bundle/remote_test.go:26 +0xb0
testing.tRunner(0x140004b4a80, 0x1072f6158)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/tektoncd/cli/pkg/bundle	0.077s
FAIL</pre>
