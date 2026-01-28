From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libks: 2.0.8 -> 2.0.9
Date: Wed, 28 Jan 2026 07:14:25 +0000
Message-ID: <484446.c3809416039@nixpkgs.nixlore.dev>
In-Reply-To: <484446@nixpkgs.nixlore.dev>
References: <484446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484446#issuecomment-3809416039
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#484446](https://github.com/NixOS/nixpkgs/pull/484446)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484446`
Commit: [`b0ffaab62fcd398e6b3a7fa53d21839c5008144e`](https://github.com/NixOS/nixpkgs/commit/b0ffaab62fcd398e6b3a7fa53d21839c5008144e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0ffaab62fcd398e6b3a7fa53d21839c5008144e..pull/484446/head))
Merge: [`5cc4ffa428f55b04b3953ef3bd241b0994b5461e`](https://github.com/NixOS/nixpkgs/commit/5cc4ffa428f55b04b3953ef3bd241b0994b5461e)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21428446052

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- freeswitch
- libks

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- freeswitch
- libks

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libks

---

Error logs: `x86_64-darwin`

libks
<pre># Looks like you failed 2 tests of 3 run.

      Start 15: teststring
13/16 Test #15: teststring .......................   Passed    0.18 sec
      Start 16: testlog
14/16 Test #16: testlog ..........................   Passed    0.18 sec
      Start 17: testjson
15/16 Test #17: testjson .........................   Passed    0.18 sec
      Start 18: testjsonschema
16/16 Test #18: testjsonschema ...................   Passed    0.18 sec

81% tests passed, 3 tests failed out of 16

Total Test time (real) = 143.05 sec

The following tests FAILED:
	  9 - testsock (Failed)
	 12 - testwebsock2 (SEGFAULT)
	 14 - testtls (Failed)
Errors while running CTest</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libks

---

Error logs: `aarch64-darwin`

libks
<pre># Looks like you failed 2 tests of 3 run.

      Start 15: teststring
13/16 Test #15: teststring .......................   Passed    0.01 sec
      Start 16: testlog
14/16 Test #16: testlog ..........................   Passed    0.01 sec
      Start 17: testjson
15/16 Test #17: testjson .........................   Passed    0.00 sec
      Start 18: testjsonschema
16/16 Test #18: testjsonschema ...................   Passed    0.01 sec

81% tests passed, 3 tests failed out of 16

Total Test time (real) = 141.74 sec

The following tests FAILED:
	  9 - testsock (Failed)
	 12 - testwebsock2 (SEGFAULT)
	 14 - testtls (Failed)
Errors while running CTest</pre>
