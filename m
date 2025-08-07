From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepsource: 0.9.0 -> 0.10.0
Date: Thu, 07 Aug 2025 09:06:45 +0000
Message-ID: <431269.c3163217292@nixpkgs.nixlore.dev>
In-Reply-To: <431269@nixpkgs.nixlore.dev>
References: <431269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431269#issuecomment-3163217292
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431269`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16799895708

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deepsource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deepsource

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- deepsource

---

Error logs: `x86_64-darwin`

deepsource
<pre>Building subPackage ./deepsource/tests
github.com/deepsourcelabs/cli/deepsource/tests: no non-test Go files in /nix/build/nix-build-deepsource-0.10.0.drv-3112-931082199/source/deepsource/tests
Building subPackage ./deepsource/transformers
Building subPackage ./deepsource/transformers/queries
Building subPackage ./utils
Building subPackage ./version
buildPhase completed in 2 minutes 50 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/deepsourcelabs/cli/command/issues/list	0.495s
ok  	github.com/deepsourcelabs/cli/command/report	0.494s
panic: failed to start HTTP mock server with error=listen tcp :8081: bind: operation not permitted

goroutine 7 [running]:
github.com/deepsourcelabs/cli/command/report/tests.graphQLMockAPIServer.func1()
	/nix/build/nix-build-deepsource-0.10.0.drv-3112-931082199/source/command/report/tests/init_test.go:28 +0xb4
created by github.com/deepsourcelabs/cli/command/report/tests.graphQLMockAPIServer in goroutine 1
	/nix/build/nix-build-deepsource-0.10.0.drv-3112-931082199/source/command/report/tests/init_test.go:25 +0x73
FAIL	github.com/deepsourcelabs/cli/command/report/tests	0.773s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- deepsource

---

Error logs: `aarch64-darwin`

deepsource
<pre>Building subPackage ./utils
Building subPackage ./version
buildPhase completed in 34 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/deepsourcelabs/cli/command/issues/list	0.013s
ok  	github.com/deepsourcelabs/cli/command/report	0.018s
ok  	github.com/deepsourcelabs/cli/command/report/tests	0.011s [no tests to run]
ok  	github.com/deepsourcelabs/cli/command/version	0.008s
ok  	github.com/deepsourcelabs/cli/config	0.009s
ok  	github.com/deepsourcelabs/cli/configvalidator	0.019s
panic: failed to start HTTP mock server with error=listen tcp :8081: bind: operation not permitted

goroutine 7 [running]:
github.com/deepsourcelabs/cli/deepsource/tests.startMockAPIServer.func1()
	/nix/build/nix-build-deepsource-0.10.0.drv-2869-3196692301/source/deepsource/tests/init_test.go:34 +0xb4
created by github.com/deepsourcelabs/cli/deepsource/tests.startMockAPIServer in goroutine 1
	/nix/build/nix-build-deepsource-0.10.0.drv-2869-3196692301/source/deepsource/tests/init_test.go:31 +0x84
FAIL	github.com/deepsourcelabs/cli/deepsource/tests	0.028s
FAIL</pre>
