From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glyphslib: 6.13.1 -> 6.14.0
Date: Sun, 16 Aug 2026 23:40:40 +0000
Message-ID: <550621.c5310269643@nixpkgs.nixlore.dev>
In-Reply-To: <550621@nixpkgs.nixlore.dev>
References: <550621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550621#issuecomment-5310269643
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550621`
Commit: `153a441a0400240380367547d1b11f31e6a84a31`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.bumpfontversion
- python314Packages.bumpfontversion
- tests.config-nix-unit

  :x: 7 packages failed to build:

- fontbakery
- python313Packages.collidoscope
- python313Packages.fontbakery
- python313Packages.notobuilder
- python314Packages.collidoscope
- python314Packages.fontbakery
- python314Packages.notobuilder

  :white_check_mark: 19 packages built:

- fira-math
- jetbrains-mono
- pixel-code
- python313Packages.babelfont
- python313Packages.diffenator2
- python313Packages.fontmake
- python313Packages.gftools
- python313Packages.glyphsets
- python313Packages.glyphslib
- python313Packages.glyphtools
- python314Packages.babelfont
- python314Packages.diffenator2
- python314Packages.fontmake
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.glyphslib
- python314Packages.glyphtools
- smc-chilanka
- smc-manjari

---

python313Packages.collidoscope
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 861, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/test/test_support.py&quot;, line 849, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 65 tests in 1.943s

FAILED (failures=12, errors=4, skipped=2)</pre>

python314Packages.collidoscope
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 897, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/test/test_support.py&quot;, line 885, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 63 tests in 2.822s

FAILED (failures=10, errors=3, skipped=2)</pre>
