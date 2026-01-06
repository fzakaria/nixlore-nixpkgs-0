From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kine: 0.14.5 -> 0.14.9
Date: Tue, 06 Jan 2026 16:25:49 +0000
Message-ID: <477478.c3715361413@nixpkgs.nixlore.dev>
In-Reply-To: <477478@nixpkgs.nixlore.dev>
References: <477478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477478#issuecomment-3715361413
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477478`
Commit: [`ef07b02dcaab03acb47e16a54dd2651132bff39e`](https://github.com/NixOS/nixpkgs/commit/ef07b02dcaab03acb47e16a54dd2651132bff39e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef07b02dcaab03acb47e16a54dd2651132bff39e..pull/477478/head))
Merge: [`d291c344eccea70c43c3cef3a6e514aa61a556ed`](https://github.com/NixOS/nixpkgs/commit/d291c344eccea70c43c3cef3a6e514aa61a556ed)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20753784972

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kine

---

Error logs: `x86_64-darwin`

kine
<pre>testing.tRunner.func1.2({0x1038e4780, 0x103b26340})
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1038e4780?, 0x103b26340?})
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
github.com/nats-io/nats-server/v2/test.RunServerCallback(0xc0001fe540?, 0x0)
	/nix/build/nix-17851-3986509287/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x24f
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-17851-3986509287/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0xc0001fe540)
	/nix/build/nix-17851-3986509287/source/pkg/drivers/nats/backend_test.go:61 +0xa5
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0xc0001fe540)
	/nix/build/nix-17851-3986509287/source/pkg/drivers/nats/backend_test.go:96 +0x35
testing.tRunner(0xc0001fe540, 0x103b1d838)
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/wzakp2xy6if4n2b4fb1fkdjwilwlpifk-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	11.925s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kine

---

Error logs: `aarch64-darwin`

kine
<pre>testing.tRunner.func1.2({0x105e0c480, 0x10604dbd0})
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x105e0c480?, 0x10604dbd0?})
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
github.com/nats-io/nats-server/v2/test.RunServerCallback(0x14000302700?, 0x0)
	/nix/build/nix-9598-273952579/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:115 +0x264
github.com/nats-io/nats-server/v2/test.RunServer(...)
	/nix/build/nix-9598-273952579/source/vendor/github.com/nats-io/nats-server/v2/test/test.go:73
github.com/k3s-io/kine/pkg/drivers/nats.setupBackend(0x14000302700)
	/nix/build/nix-9598-273952579/source/pkg/drivers/nats/backend_test.go:61 +0x88
github.com/k3s-io/kine/pkg/drivers/nats.TestBackend_Create(0x14000302700)
	/nix/build/nix-9598-273952579/source/pkg/drivers/nats/backend_test.go:96 +0x30
testing.tRunner(0x14000302700, 0x1060450f8)
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/fy2aq0rg6vbiyjfdpqy3429hqsan7iwm-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/k3s-io/kine/pkg/drivers/nats	10.068s
FAIL</pre>
