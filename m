From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir: 2.22.1 -> 2.22.2
Date: Sun, 05 Oct 2025 21:38:16 +0000
Message-ID: <446608.c3369348210@nixpkgs.nixlore.dev>
In-Reply-To: <446608@nixpkgs.nixlore.dev>
References: <446608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446608#issuecomment-3369348210
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446608`
Commit: [`1b51260d359dcc8a520e5ef97c8aacacbc29ee6d`](https://github.com/NixOS/nixpkgs/commit/1b51260d359dcc8a520e5ef97c8aacacbc29ee6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b51260d359dcc8a520e5ef97c8aacacbc29ee6d..pull/446608/head))
Merge: [`b1ec9de44e6cd7a4318e04a16b84e394d65998a0`](https://github.com/NixOS/nixpkgs/commit/b1ec9de44e6cd7a4318e04a16b84e394d65998a0)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18264066863

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mir
- mir.dev
- miracle-wm
- miriway

---

Error logs: `x86_64-linux`

mir
<pre>      Start 81: mir_unit_tests_atomic-kms
78/84 Test #81: mir_unit_tests_atomic-kms ........................................................................................................   Passed    0.39 sec
      Start 82: mir_unit_tests_eglstream-kms
79/84 Test #82: mir_unit_tests_eglstream-kms .....................................................................................................   Passed    0.19 sec
      Start 83: mir_unit_tests_x11
80/84 Test #83: mir_unit_tests_x11 ...............................................................................................................   Passed    0.42 sec
      Start 84: mir_unit_tests_virtual
81/84 Test #84: mir_unit_tests_virtual ...........................................................................................................   Passed    0.38 sec
82/84 Test #75: mir_integration_tests ............................................................................................................   Passed   60.66 sec
83/84 Test  #4: wlcs .............................................................................................................................   Passed  116.83 sec
84/84 Test #77: mir_unit_tests ...................................................................................................................   Passed   88.29 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 117.29 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- mir
- mir.dev
- miracle-wm
- miriway

---

Error logs: `aarch64-linux`

mir
<pre>      Start 81: mir_unit_tests_atomic-kms
78/84 Test #81: mir_unit_tests_atomic-kms ........................................................................................................   Passed    0.30 sec
      Start 82: mir_unit_tests_eglstream-kms
79/84 Test #82: mir_unit_tests_eglstream-kms .....................................................................................................   Passed    0.16 sec
      Start 83: mir_unit_tests_x11
80/84 Test #83: mir_unit_tests_x11 ...............................................................................................................   Passed    0.31 sec
      Start 84: mir_unit_tests_virtual
81/84 Test #84: mir_unit_tests_virtual ...........................................................................................................   Passed    0.31 sec
82/84 Test #75: mir_integration_tests ............................................................................................................   Passed   60.42 sec
83/84 Test #77: mir_unit_tests ...................................................................................................................   Passed   74.95 sec
84/84 Test  #4: wlcs .............................................................................................................................   Passed  103.11 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 103.12 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
