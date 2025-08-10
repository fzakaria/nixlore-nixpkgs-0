From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dep-logic: 0.5.1 -> 0.5.2
Date: Sun, 10 Aug 2025 19:37:04 +0000
Message-ID: <432601.c3172848728@nixpkgs.nixlore.dev>
In-Reply-To: <432601@nixpkgs.nixlore.dev>
References: <432601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432601#issuecomment-3172848728
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432601`
Commit: `2f806cc5eeddbce18b61bb74c19a0492bdc765d2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

  :white_check_mark: 4 packages built:

- python312Packages.dep-logic
- python312Packages.dep-logic.dist
- python313Packages.dep-logic
- python313Packages.dep-logic.dist

---

Error logs: `x86_64-linux`

pdm
<pre>INFO     pdm.termui:reporters.py:49     python None
INFO     pdm.termui:reporters.py:49     django 2.2.9
INFO     pdm.termui:reporters.py:49       pytz 2019.3
INFO     pdm.termui:reporters.py:49   sqlparse 0.3.0
INFO     unearth.preparer:preparer.py:329 The file /build/pytest-of-nixbld/pytest-0/popen-gw11/test_install_from_lock_with_hi0 is a local directory, use it directly
=============================== warnings summary ===============================
tests/test_integration.py:28: 12 warnings
  /build/source/tests/test_integration.py:28: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_integration.py:47: Need at least 2 Python versions to test
SKIPPED [1] tests/test_integration.py:58: Need at least 2 Python versions to test
SKIPPED [1] tests/test_integration.py:99: Need at least 2 Python versions to test
SKIPPED [1] tests/test_integration.py:112: Need at least 2 Python versions to test
SKIPPED [1] tests/test_utils.py:170: Windows test
FAILED tests/cli/test_install.py::test_install_from_lock_with_higher_version - AssertionError: assert 'WARNING: Found lock target' in ''
 +  where '' = RunResult(exit_code=0, stdout='Synchronizing working set with resolved packages: 3 to add, 0 to update, 0 to remove\n\...0 successful\n  ✔ Install test-project 0.0.0 successful\n\n  0:00:00 🎉 All complete! 3/3\n', stderr='', exception=None).stderr
============ 1 failed, 962 passed, 5 skipped, 12 warnings in 17.61s ============</pre>
