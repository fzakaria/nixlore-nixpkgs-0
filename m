From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 23.2.7.0 -> 23.2.9.0
Date: Mon, 06 Apr 2026 12:54:12 +0000
Message-ID: <507235.c4192356448@nixpkgs.nixlore.dev>
In-Reply-To: <507235@nixpkgs.nixlore.dev>
References: <507235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507235#issuecomment-4192356448
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507235`
Commit: [`8db363dbda33cf12df73d08e930fd566ed8abe7e`](https://github.com/NixOS/nixpkgs/commit/8db363dbda33cf12df73d08e930fd566ed8abe7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8db363dbda33cf12df73d08e930fd566ed8abe7e..pull/507235/head))
Merge: [`549e6900c5f5d15db7b48427812de43d48e17517`](https://github.com/NixOS/nixpkgs/commit/549e6900c5f5d15db7b48427812de43d48e17517)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24031731476

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- basicswap
- basicswap.dist
- particl-core

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- particl-core

---

Error logs: `x86_64-darwin`

particl-core
<pre>test/getarg_tests.cpp:19: Test suite &quot;getarg_tests&quot; is skipped because disabled
test/hash_tests.cpp:13: Test suite &quot;hash_tests&quot; is skipped because disabled
test/i2p_tests.cpp:18: Entering test suite &quot;i2p_tests&quot;
test/i2p_tests.cpp:20: Entering test case &quot;unlimited_recv&quot;
libc++abi: terminating due to uncaught exception of type std::runtime_error: &#x27;too many bytes without a terminator&#x27; not found in debug log

2026-04-06T12:53:30Z Seed: Setting random seed for current tests to RANDOM_CTX_SEED=95eb3a0a5904f39b2f6871b660d56af5f602efd7940b74439aa9a4464d213c35
2026-04-06T12:53:30.821845Z [test] [init/common.cpp:172] [LogPackageVersion] Particl Core version v23.2.9.0 (release build)
2026-04-06T12:53:30.848766Z [test] [script/sigcache.cpp:102] [InitSignatureCache] Using 16 MiB out of 32/2 requested for signature cache, able to store 524288 elements
2026-04-06T12:53:30.879471Z [test] [validation.cpp:1759] [InitScriptExecutionCache] Using 16 MiB out of 32/2 requested for script execution cache, able to store 524288 elements
make[4]: *** [Makefile:21510: test/i2p_tests.cpp.test] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/nix/build/nix-62936-1959103254/source/src&#x27;
make[3]: *** [Makefile:19648: check-am] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-62936-1959103254/source/src&#x27;
make[2]: *** [Makefile:19280: check-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-62936-1959103254/source/src&#x27;
make[1]: *** [Makefile:19650: check] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-62936-1959103254/source/src&#x27;
make: *** [Makefile:852: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- particl-core

---

Error logs: `aarch64-darwin`

particl-core
<pre>test/getarg_tests.cpp:19: Test suite &quot;getarg_tests&quot; is skipped because disabled
test/hash_tests.cpp:13: Test suite &quot;hash_tests&quot; is skipped because disabled
test/i2p_tests.cpp:18: Entering test suite &quot;i2p_tests&quot;
test/i2p_tests.cpp:20: Entering test case &quot;unlimited_recv&quot;
libc++abi: terminating due to uncaught exception of type std::runtime_error: &#x27;too many bytes without a terminator&#x27; not found in debug log

2026-04-06T12:40:47Z Seed: Setting random seed for current tests to RANDOM_CTX_SEED=21702bb5224eb498f366a563de132bb9965011ce5a47899a1a4a5e25721567ad
2026-04-06T12:40:47.604527Z [test] [init/common.cpp:172] [LogPackageVersion] Particl Core version v23.2.9.0 (release build)
2026-04-06T12:40:47.605820Z [test] [script/sigcache.cpp:102] [InitSignatureCache] Using 16 MiB out of 32/2 requested for signature cache, able to store 524288 elements
2026-04-06T12:40:47.606898Z [test] [validation.cpp:1759] [InitScriptExecutionCache] Using 16 MiB out of 32/2 requested for script execution cache, able to store 524288 elements
make[4]: *** [Makefile:21510: test/i2p_tests.cpp.test] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/nix/build/nix-77320-1719103942/source/src&#x27;
make[3]: *** [Makefile:19648: check-am] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-77320-1719103942/source/src&#x27;
make[2]: *** [Makefile:19280: check-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-77320-1719103942/source/src&#x27;
make[1]: *** [Makefile:19650: check] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-77320-1719103942/source/src&#x27;
make: *** [Makefile:852: check-recursive] Error 1</pre>
