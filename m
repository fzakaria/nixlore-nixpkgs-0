From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.33.9 -> 0.33.10
Date: Fri, 06 Feb 2026 21:07:33 +0000
Message-ID: <484923.c3862573455@nixpkgs.nixlore.dev>
In-Reply-To: <484923@nixpkgs.nixlore.dev>
References: <484923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484923#issuecomment-3862573455
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484923`
Commit: `079d6b841e6a3f2c05848ff15a6e2025b857261d`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- python314Packages.datalad.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist

  :white_check_mark: 10 packages built:

- bup
- git-annex
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc
- nixpkgs-manual
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python314Packages.git-annex-adapter
- python314Packages.git-annex-adapter.dist

---

Error logs: `x86_64-linux`

datalad
<pre>action summary:
  add (ok: 1)
  save (ok: 1)
install(ok): /build/datalad_temp_test_popen_invocationz5e_s_5u (dataset)
=============================== warnings summary ===============================
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
  /build/source/datalad/distribution/tests/test_get.py:220: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad/runner/tests/test_nonasyncrunner.py::test_popen_invocation - AssertionError: Child is stuck!
= 1 failed, 1119 passed, 98 skipped, 3 xfailed, 1 xpassed, 8 warnings in 1169.10s (0:19:29) =</pre>

python314Packages.datalad
<pre>action summary:
  add (ok: 1)
  save (ok: 1)
install(ok): /build/datalad_temp_test_popen_invocationocpq5x2n (dataset)
=============================== warnings summary ===============================
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
datalad/distribution/tests/test_get.py:220
  /build/source/datalad/distribution/tests/test_get.py:220: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad/runner/tests/test_nonasyncrunner.py::test_popen_invocation - AssertionError: Child is stuck!
= 1 failed, 1119 passed, 98 skipped, 3 xfailed, 1 xpassed, 8 warnings in 1174.24s (0:19:34) =</pre>

(datalad is always broken)
