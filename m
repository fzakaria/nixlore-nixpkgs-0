From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0.2.12 -> 0.2.13
Date: Mon, 24 Nov 2025 08:23:19 +0000
Message-ID: <464305.c3569477485@nixpkgs.nixlore.dev>
In-Reply-To: <464305@nixpkgs.nixlore.dev>
References: <464305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464305#issuecomment-3569477485
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464305`
Commit: [`aa6fb59c51e20bea3c0acc1605f61e28c4dcd7d3`](https://github.com/NixOS/nixpkgs/commit/aa6fb59c51e20bea3c0acc1605f61e28c4dcd7d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa6fb59c51e20bea3c0acc1605f61e28c4dcd7d3..pull/464305/head))
Merge: [`67f166a35bf516982e1e2ff2e7b3aa2e839a0047`](https://github.com/NixOS/nixpkgs/commit/67f166a35bf516982e1e2ff2e7b3aa2e839a0047)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19627105685

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- naja
- naja.dev
- naja.lib

---

Error logs: `x86_64-darwin`

naja
<pre>[ RUN      ] ReductionOptTests.testTruthTablesMap_bne
sh: dot: command not found
Command execution failed.

401/402 Test #400: MetricsTests.simpleTest .............................................................................   Passed    0.11 sec
402/402 Test #402: YosysLibertyTest1.test0 .............................................................................   Passed    0.10 sec

99% tests passed, 6 tests failed out of 402

Total Test time (real) =  15.39 sec

The following tests FAILED:
	352 - BNETests.normalizeNodeDeletion (ILLEGAL)
	354 - BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval (ILLEGAL)
	361 - LoadlessRemoveLogicTests.simple_2_loadless_2_levels (ILLEGAL)
	363 - LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne (ILLEGAL)
	393 - ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions (ILLEGAL)
	399 - ReductionOptTests.testTruthTablesMap_bne (ILLEGAL)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- naja
- naja.dev
- naja.lib

---

Error logs: `aarch64-darwin`

naja
<pre>[ RUN      ] ReductionOptTests.testTruthTablesMap_bne
sh: dot: command not found
Command execution failed.

401/402 Test #401: YosysLibertyTest0.test0 .............................................................................   Passed    0.02 sec
402/402 Test #402: YosysLibertyTest1.test0 .............................................................................   Passed    0.02 sec

99% tests passed, 6 tests failed out of 402

Total Test time (real) =   2.03 sec

The following tests FAILED:
	352 - BNETests.normalizeNodeDeletion (SIGTRAP)
	354 - BNETests.blockedNormalizeNodeDeletionOrphanNodeRemoval (SIGTRAP)
	361 - LoadlessRemoveLogicTests.simple_2_loadless_2_levels (SIGTRAP)
	363 - LoadlessRemoveLogicTests.simple_2_loadless_3_levels_bne (SIGTRAP)
	393 - ConstantPropagationTests.TestConstantPropagationAND_Hierarchical_duplicated_nested_actions (SIGTRAP)
	399 - ReductionOptTests.testTruthTablesMap_bne (SIGTRAP)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
