From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: fix build on x86_64-darwin
Date: Thu, 09 Oct 2025 15:51:42 +0000
Message-ID: <450241.c3386428241@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241#issuecomment-3386428241
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450241 -p catalyst`
Commit: [`af63cefc4600e88b8b1e4bd4b523740720f9fc66`](https://github.com/NixOS/nixpkgs/commit/af63cefc4600e88b8b1e4bd4b523740720f9fc66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af63cefc4600e88b8b1e4bd4b523740720f9fc66..pull/450241/head))
Merge: [`f593deb6586ac1895df1140921c389a033bb54c9`](https://github.com/NixOS/nixpkgs/commit/f593deb6586ac1895df1140921c389a033bb54c9)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/18380208859

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- catalyst

---

Error logs: `x86_64-darwin`

catalyst
<pre>      Start 41: test-install-replay_missing_initialize_data-prepare
40/46 Test #41: test-install-replay_missing_initialize_data-prepare ...   Passed    0.25 sec
      Start 42: test-install-replay_missing_initialize_data
41/46 Test #38: test-install-replay_no_data_dump_dir ..................   Passed   41.33 sec
      Start 44: test-build-replay_missing_execute_invc
42/46 Test #40: test-build-replay_missing_initialize_data .............   Passed   41.80 sec
      Start 45: test-install-replay_missing_execute_invc-prepare
43/46 Test #45: test-install-replay_missing_execute_invc-prepare ......   Passed    0.46 sec
      Start 46: test-install-replay_missing_execute_invc
44/46 Test #44: test-build-replay_missing_execute_invc ................   Passed   42.66 sec
45/46 Test #42: test-install-replay_missing_initialize_data ...........   Passed   44.17 sec
46/46 Test #46: test-install-replay_missing_execute_invc ..............   Passed   42.53 sec

98% tests passed, 1 tests failed out of 46

Total Test time (real) = 313.56 sec

The following tests FAILED:
	 17 - catalyst-abi-nm (Failed)
Errors while running CTest</pre>
