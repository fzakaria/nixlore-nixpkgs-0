From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scip: 0.5.1 -> 0.6.1
Date: Sat, 04 Oct 2025 17:42:51 +0000
Message-ID: <448358.c3368439818@nixpkgs.nixlore.dev>
In-Reply-To: <448358@nixpkgs.nixlore.dev>
References: <448358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448358#issuecomment-3368439818
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448358`
Commit: [`e7a56476abedcc4966c19bb3543aa1a955287cbc`](https://github.com/NixOS/nixpkgs/commit/e7a56476abedcc4966c19bb3543aa1a955287cbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7a56476abedcc4966c19bb3543aa1a955287cbc..pull/448358/head))
Merge: [`a827769428e1f31c02e0203ef4e9a0254b33151e`](https://github.com/NixOS/nixpkgs/commit/a827769428e1f31c02e0203ef4e9a0254b33151e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245446574

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-linux`

  :x: 1 package failed to build:

- scip

---

Error logs: `aarch64-linux`

scip
<pre>Building subPackage ./bindings/go/scip/testutil
Building subPackage ./cmd/scip
Building subPackage ./cmd/scip/tests/reprolang/bindings/go/repro
Building subPackage ./cmd/scip/tests/reprolang/src
buildPhase completed in 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/sourcegraph/scip/bindings/go/scip	0.164s
ok  	github.com/sourcegraph/scip/bindings/go/scip/internal	0.003s [no tests to run]
--- FAIL: TestParseSymbol_ZeroAllocationsIfMemoryAvailable (0.00s)
    low_mem_test.go:89:
        	Error Trace:	/build/source/bindings/go/scip/memtest/low_mem_test.go:89
        	Error:      	Not equal:
        	            	expected: 0x43d71948
        	            	actual  : 0x43d719a8
        	Test:       	TestParseSymbol_ZeroAllocationsIfMemoryAvailable
        	Messages:   	pre-allocated symbol should not cause extra allocations
FAIL
FAIL	github.com/sourcegraph/scip/bindings/go/scip/memtest	1.495s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- scip
