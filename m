From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-bio: add missing dependency, reenable test
Date: Sat, 20 Sep 2025 17:25:00 +0000
Message-ID: <444057.c3315122878@nixpkgs.nixlore.dev>
In-Reply-To: <444057@nixpkgs.nixlore.dev>
References: <444057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444057#issuecomment-3315122878
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444057`
Commit: `0a98febe6b3ddeffc2e51a89fd2328fc39171794`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tebreak
- tebreak.dist

  :white_check_mark: 4 packages built:

- python312Packages.scikit-bio
- python312Packages.scikit-bio.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist

---

Error logs: `x86_64-linux`

tebreak
<pre>2025-09-20 17:24:15,026 finished loading test/example.pickle
2025-09-20 17:24:15,026 raw candidate count: 0
2025-09-20 17:24:15,092 prefiltered candidate count: 0
2025-09-20 17:24:15,092 prepare reference lib/teref.human.fa...
2025-09-20 17:24:15,253 tebreak finished, final output table: test/example.table.txt
/build/source/test /build/source
F
======================================================================
FAIL: test_equal_output (__main__.MyTestCase.test_equal_output)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/test/checktest.py&quot;, line 9, in test_equal_output
    self.assertEqual(len(expected.readlines()), len(output.readlines()))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 6 != 0

----------------------------------------------------------------------
Ran 1 test in 0.001s

FAILED (failures=1)</pre>
