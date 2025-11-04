From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scip: 0.5.1 -> 0.6.1
Date: Tue, 04 Nov 2025 22:15:35 +0000
Message-ID: <458426.c3488197758@nixpkgs.nixlore.dev>
In-Reply-To: <458426@nixpkgs.nixlore.dev>
References: <458426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458426#issuecomment-3488197758
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458426`
Commit: [`7aa0221870bd08483f28f5955fb2620f13361d24`](https://github.com/NixOS/nixpkgs/commit/7aa0221870bd08483f28f5955fb2620f13361d24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7aa0221870bd08483f28f5955fb2620f13361d24..pull/458426/head))
Merge: [`2c815df0390c6903afd7e01472ab6460e87d3eb3`](https://github.com/NixOS/nixpkgs/commit/2c815df0390c6903afd7e01472ab6460e87d3eb3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19083989342

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- scip

---

Error logs: `x86_64-darwin`

scip
<pre>github.com/sourcegraph/scip/bindings/go/scip/memtest: no non-test Go files in /nix/build/nix-build-scip-0.6.1.drv-4659-4164315285/source/bindings/go/scip/memtest
Building subPackage ./bindings/go/scip/speedtest
Building subPackage ./bindings/go/scip/testutil
Building subPackage ./cmd/scip
Building subPackage ./cmd/scip/tests/reprolang/bindings/go/repro
Building subPackage ./cmd/scip/tests/reprolang/src
buildPhase completed in 6 minutes 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/sourcegraph/scip/bindings/go/scip	2.344s
ok  	github.com/sourcegraph/scip/bindings/go/scip/internal	0.942s [no tests to run]
ok  	github.com/sourcegraph/scip/bindings/go/scip/memtest	6.239s
ok  	github.com/sourcegraph/scip/bindings/go/scip/testutil	0.755s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-scip-0.6.1.drv-4659-4164315285/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/sourcegraph/scip/cmd/scip	2.065s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- scip

---

Error logs: `aarch64-darwin`

scip
<pre>github.com/sourcegraph/scip/bindings/go/scip/memtest: no non-test Go files in /nix/build/nix-build-scip-0.6.1.drv-5543-3801014237/source/bindings/go/scip/memtest
Building subPackage ./bindings/go/scip/speedtest
Building subPackage ./bindings/go/scip/testutil
Building subPackage ./cmd/scip
Building subPackage ./cmd/scip/tests/reprolang/bindings/go/repro
Building subPackage ./cmd/scip/tests/reprolang/src
buildPhase completed in 51 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/sourcegraph/scip/bindings/go/scip	0.201s
ok  	github.com/sourcegraph/scip/bindings/go/scip/internal	0.010s [no tests to run]
ok  	github.com/sourcegraph/scip/bindings/go/scip/memtest	1.052s
ok  	github.com/sourcegraph/scip/bindings/go/scip/testutil	0.010s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-scip-0.6.1.drv-5543-3801014237/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/sourcegraph/scip/cmd/scip	0.040s
FAIL</pre>
