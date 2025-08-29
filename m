From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.29.0 -> 1.30.0
Date: Fri, 29 Aug 2025 15:48:16 +0000
Message-ID: <438075.c3237490660@nixpkgs.nixlore.dev>
In-Reply-To: <438075@nixpkgs.nixlore.dev>
References: <438075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438075#issuecomment-3237490660
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438075`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17328069713

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stripe-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `x86_64-darwin`

stripe-cli
<pre>testing.tRunner.func1.2({0x1016e14e0, 0xc000226350})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1734 +0x21c
testing.tRunner.func1()
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1737 +0x35e
panic({0x1016e14e0?, 0xc000226350?})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/runtime/panic.go:792 +0x132
net/http/httptest.newLocalListener()
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1017ed360, 0xc000226310})
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/stripe/stripe-cli/pkg/cmd/resource.TestRunEventsResendCmd(0xc00026c1c0)
	/nix/build/nix-build-stripe-cli-1.30.0.drv-3425-3672344058/source/pkg/cmd/resource/events_resend_test.go:19 +0x85
testing.tRunner(0xc00026c1c0, 0x1017e78e0)
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1792 +0xf4
created by testing.(*T).Run in goroutine 1
	/nix/store/kcj6a7xghpcsg6by6kkc03s3rr2v34il-go-1.24.6/share/go/src/testing/testing.go:1851 +0x413
FAIL	github.com/stripe/stripe-cli/pkg/cmd/resource	1.206s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- stripe-cli

---

Error logs: `aarch64-darwin`

stripe-cli
<pre>testing.tRunner.func1.2({0x104a4b3a0, 0x14000053590})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1737 +0x334
panic({0x104a4b3a0?, 0x14000053590?})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104b56fc0, 0x14000053550})
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/stripe/stripe-cli/pkg/cmd/resource.TestRunEventsResendCmd(0x140001ba540)
	/nix/build/nix-build-stripe-cli-1.30.0.drv-3180-2493670920/source/pkg/cmd/resource/events_resend_test.go:19 +0x78
testing.tRunner(0x140001ba540, 0x104b51540)
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 1
	/nix/store/rgmygksbfyy75iappxpinv0y8lxfq35x-go-1.24.6/share/go/src/testing/testing.go:1851 +0x374
FAIL	github.com/stripe/stripe-cli/pkg/cmd/resource	0.042s
FAIL</pre>
