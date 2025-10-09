From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: fix build on x86_64-darwin
Date: Thu, 09 Oct 2025 11:12:14 +0000
Message-ID: <450241.c3385365446@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241#issuecomment-3385365446
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450241 -p catalyst`
Commit: [`4d0a26cf9907f187db545cb2798cab9939dd8435`](https://github.com/NixOS/nixpkgs/commit/4d0a26cf9907f187db545cb2798cab9939dd8435) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d0a26cf9907f187db545cb2798cab9939dd8435..pull/450241/head))
Merge: [`4e25d32b9eebd7479c9e37ae38b25ce3d530375a`](https://github.com/NixOS/nixpkgs/commit/4e25d32b9eebd7479c9e37ae38b25ce3d530375a)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18374024456

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- catalyst

---

Error logs: `x86_64-darwin`

catalyst
<pre>      Start 41: test-install-replay_missing_initialize_data-prepare
40/46 Test #41: test-install-replay_missing_initialize_data-prepare ...   Passed    0.24 sec
      Start 42: test-install-replay_missing_initialize_data
41/46 Test #38: test-install-replay_no_data_dump_dir ..................   Passed   49.77 sec
      Start 44: test-build-replay_missing_execute_invc
42/46 Test #40: test-build-replay_missing_initialize_data .............   Passed   49.65 sec
      Start 45: test-install-replay_missing_execute_invc-prepare
43/46 Test #45: test-install-replay_missing_execute_invc-prepare ......   Passed    0.28 sec
      Start 46: test-install-replay_missing_execute_invc
44/46 Test #42: test-install-replay_missing_initialize_data ...........   Passed   52.71 sec
45/46 Test #44: test-build-replay_missing_execute_invc ................   Passed   50.84 sec
46/46 Test #46: test-install-replay_missing_execute_invc ..............   Passed   49.94 sec

98% tests passed, 1 tests failed out of 46

Total Test time (real) = 284.89 sec

The following tests FAILED:
	 17 - catalyst-abi-nm (Failed)
Errors while running CTest</pre>
