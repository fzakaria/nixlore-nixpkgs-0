From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kine: 0.14.0 -> 0.14.1
Date: Mon, 22 Sep 2025 03:46:03 +0000
Message-ID: <443317.c3316664945@nixpkgs.nixlore.dev>
In-Reply-To: <443317@nixpkgs.nixlore.dev>
References: <443317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443317#issuecomment-3316664945
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443317`
Commit: [`562ab86b183b65ed2b4da38b6d314165eef2bb5d`](https://github.com/NixOS/nixpkgs/commit/562ab86b183b65ed2b4da38b6d314165eef2bb5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/562ab86b183b65ed2b4da38b6d314165eef2bb5d..pull/443317/head))
Merge: [`469e9c2816ea1ae74a46e0228e0b789c73e551e0`](https://github.com/NixOS/nixpkgs/commit/469e9c2816ea1ae74a46e0228e0b789c73e551e0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17903336490

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kine

---

Error logs: `x86_64-darwin`

kine
<pre>testing.tRunner.func1.2({0x101d05d80, 0x101f3fb80})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x101d05d80?, 0x101f3fb80?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
github.com/nats-io/nats-server/v2/test.RunServerCallback(0xc000102fc0?, 0x0)
	/nix/build/nix-build-kine-0.14.1.drv-5570-4059123053/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x24f
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-build-kine-0.14.1.drv-5570-4059123053/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0xc000102fc0)
	/nix/build/nix-build-kine-0.14.1.drv-5570-4059123053/source/pkg/drivers/nats/backend_test.go:68 +0xa5
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0xc000102fc0)
	/nix/build/nix-build-kine-0.14.1.drv-5570-4059123053/source/pkg/drivers/nats/backend_test.go:103 +0x35
testing.tRunner(0xc000102fc0, 0x101f374a8)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	11.758s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kine

---

Error logs: `aarch64-darwin`

kine
<pre>testing.tRunner.func1.2({0x103c78a80, 0x103eb2420})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1875 +0x31c
panic({0x103c78a80?, 0x103eb2420?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/runtime/panic.go:783 +0x120
github.com/nats-io/nats-server/v2/test.RunServerCallback(0x14000402540?, 0x0)
	/nix/build/nix-build-kine-0.14.1.drv-21618-1218178518/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x264
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-build-kine-0.14.1.drv-21618-1218178518/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0x14000402540)
	/nix/build/nix-build-kine-0.14.1.drv-21618-1218178518/source/pkg/drivers/nats/backend_test.go:68 +0x88
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0x14000402540)
	/nix/build/nix-build-kine-0.14.1.drv-21618-1218178518/source/pkg/drivers/nats/backend_test.go:103 +0x30
testing.tRunner(0x14000402540, 0x103ea9d68)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	10.054s
FAIL</pre>
