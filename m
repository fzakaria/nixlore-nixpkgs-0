From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kine: 0.14.5 -> 0.14.9
Date: Thu, 18 Dec 2025 00:58:53 +0000
Message-ID: <456555.c3667810394@nixpkgs.nixlore.dev>
In-Reply-To: <456555@nixpkgs.nixlore.dev>
References: <456555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456555#issuecomment-3667810394
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456555 -a kine.tests`
Commit: [`22d9407058e19f306941d8ce1906953e2d8f1633`](https://github.com/NixOS/nixpkgs/commit/22d9407058e19f306941d8ce1906953e2d8f1633) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22d9407058e19f306941d8ce1906953e2d8f1633..pull/456555/head))
Merge: [`803e407b09b561485479885fc3f2fd04c8311fc6`](https://github.com/NixOS/nixpkgs/commit/803e407b09b561485479885fc3f2fd04c8311fc6)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20321836367

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- kine.tests

  :white_check_mark: 1 package built:

- kine

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- kine.tests

  :white_check_mark: 1 package built:

- kine

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- kine.tests

  :x: 1 package failed to build:

- kine

---

Error logs: `x86_64-darwin`

kine
<pre>testing.tRunner.func1.2({0x1019a1780, 0x101be3340})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1019a1780?, 0x101be3340?})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/runtime/panic.go:783 +0x132
github.com/nats-io/nats-server/v2/test.RunServerCallback(0xc000102c40?, 0x0)
	/nix/build/nix-16064-4207037405/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x24f
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-16064-4207037405/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0xc000102c40)
	/nix/build/nix-16064-4207037405/source/pkg/drivers/nats/backend_test.go:61 +0xa5
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0xc000102c40)
	/nix/build/nix-16064-4207037405/source/pkg/drivers/nats/backend_test.go:96 +0x35
testing.tRunner(0xc000102c40, 0x101bda838)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	12.313s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- kine.tests

  :x: 1 package failed to build:

- kine

---

Error logs: `aarch64-darwin`

kine
<pre>testing.tRunner.func1.2({0x101b5c480, 0x101d9dbd0})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1875 +0x31c
panic({0x101b5c480?, 0x101d9dbd0?})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/runtime/panic.go:783 +0x120
github.com/nats-io/nats-server/v2/test.RunServerCallback(0x14000394380?, 0x0)
	/nix/build/nix-4851-161454617/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x264
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-4851-161454617/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0x14000394380)
	/nix/build/nix-4851-161454617/source/pkg/drivers/nats/backend_test.go:61 +0x88
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0x14000394380)
	/nix/build/nix-4851-161454617/source/pkg/drivers/nats/backend_test.go:96 +0x30
testing.tRunner(0x14000394380, 0x101d950f8)
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	10.044s
FAIL</pre>
