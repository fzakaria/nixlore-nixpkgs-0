From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 156 -> 165
Date: Mon, 22 Sep 2025 12:07:35 +0000
Message-ID: <445207.c3318588298@nixpkgs.nixlore.dev>
In-Reply-To: <445207@nixpkgs.nixlore.dev>
References: <445207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445207#issuecomment-3318588298
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445207`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17914535589

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llama-swap

---

Error logs: `x86_64-darwin`

llama-swap
<pre>            	Error Trace:	/nix/build/nix-4051-3522539844/source/proxy/proxymanager_test.go:466
            	Error:      	&quot;[]&quot; should have 1 item(s), but has 0
            	Test:       	TestProxyManager_RunningEndpoint/single_model_loaded
panic: runtime error: index out of range [0] with length 0 [recovered, repanicked]

goroutine 273 [running]:
testing.tRunner.func1.2({0x239e660, 0xc0002c4018})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1875 +0x35b
panic({0x239e660?, 0xc0002c4018?})
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/runtime/panic.go:783 +0x132
github.com/mostlygeek/llama-swap/proxy.TestProxyManager_RunningEndpoint.func2(0xc000391340)
	/nix/build/nix-4051-3522539844/source/proxy/proxymanager_test.go:469 +0x413
testing.tRunner(0xc000391340, 0xc000374a60)
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 223
	/nix/store/hz7dfw13v8iff4vf6vbnqnlnd7wh7j5x-go-1.25.0/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/mostlygeek/llama-swap/proxy	22.794s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llama-swap

---

Error logs: `aarch64-darwin`

llama-swap
<pre>        	            	+(proxy.ProcessState) (len=7) &quot;stopped&quot;

        	Test:       	TestProcess_ShutdownInterruptsHealthCheck
panic: Fail in goroutine after TestProcess_ConcurrencyLimit has completed

goroutine 19 [running]:
testing.(*common).Fail(0x14000082a80)
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:960 +0xbc
testing.(*common).Errorf(0x14000082a80, {0x104bff239?, 0x2?}, {0x140002b81c0?, 0x104dbdb60?, 0x24?})
	/nix/store/cr196bvbbai01r0w11p1inkzkdrqdx6y-go-1.25.0/share/go/src/testing/testing.go:1205 +0x60
github.com/stretchr/testify/assert.Fail({0x104e21200, 0x14000082a80}, {0x140003620f0, 0x27}, {0x0, 0x0, 0x0})
	/nix/build/nix-14350-1362243745/source/vendor/github.com/stretchr/testify/assert/assertions.go:363 +0x2d4
github.com/stretchr/testify/assert.Equal({0x104e21200, 0x14000082a80}, {0x104d69900, 0x104d1e250}, {0x104d69900, 0x140002800f0}, {0x0, 0x0, 0x0})
	/nix/build/nix-14350-1362243745/source/vendor/github.com/stretchr/testify/assert/assertions.go:466 +0x1fc
github.com/mostlygeek/llama-swap/proxy.TestProcess_ConcurrencyLimit.func1()
	/nix/build/nix-14350-1362243745/source/proxy/process_test.go:361 +0x11c
created by github.com/mostlygeek/llama-swap/proxy.TestProcess_ConcurrencyLimit in goroutine 18
	/nix/build/nix-14350-1362243745/source/proxy/process_test.go:357 +0x2e0
FAIL	github.com/mostlygeek/llama-swap/proxy	9.634s
FAIL</pre>
