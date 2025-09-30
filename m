From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfortran: init at 0.68.0
Date: Tue, 30 Sep 2025 10:03:39 +0000
Message-ID: <447407.c3351087220@nixpkgs.nixlore.dev>
In-Reply-To: <447407@nixpkgs.nixlore.dev>
References: <447407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447407#issuecomment-3351087220
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447407`
Commit: [`50e89bd362c422447543845c42ca770832c91917`](https://github.com/NixOS/nixpkgs/commit/50e89bd362c422447543845c42ca770832c91917) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50e89bd362c422447543845c42ca770832c91917..pull/447407/head))
Merge: [`9aee134906f9bd8d93ae3a41aa87eb08261b0f45`](https://github.com/NixOS/nixpkgs/commit/9aee134906f9bd8d93ae3a41aa87eb08261b0f45)

Logs: https://github.com/taranarmo/nixpkgs-review-gha/actions/runs/18122462144

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lfortran

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lfortran

---

Error logs: `aarch64-linux`

lfortran
<pre>/build/source/src/lfortran/tests/ir.ll:5:20: error: &#x27;%b&#x27; defined with type &#x27;i64&#x27; but expected &#x27;i32&#x27;
  %s = add i32 %a, %b
                   ^
libunwind: __unw_add_dynamic_fde: bad fde: FDE is really a CIE
===============================================================================
[doctest] test cases:  95 |  94 passed | 1 failed | 0 skipped
[doctest] assertions: 674 | 673 passed | 1 failed |
[doctest] Status: FAILURE!

75% tests passed, 1 tests failed out of 4

Total Test time (real) =   0.20 sec

The following tests FAILED:
	  3 - test_lfortran (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/test.util
cd /build/source/build &amp;&amp; /nix/store/9v4ip3df0nx55vwqm1gvfiff0j0as7ik-cmake-3.31.7/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lfortran

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lfortran
