From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patool: 4.0.4 -> 4.0.5
Date: Sat, 04 Jul 2026 17:43:17 +0000
Message-ID: <521565.c4883268426@nixpkgs.nixlore.dev>
In-Reply-To: <521565@nixpkgs.nixlore.dev>
References: <521565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521565#issuecomment-4883268426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521565`
Commit: `81a53b7b6c2842cd4d766124b628a3a11cae4f64`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.heudiconv

  :white_check_mark: 12 packages built:

- bottles
- bottles-unwrapped
- crosspatch
- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- patool (python313Packages.patool)
- portmod
- python313Packages.datalad-next
- python313Packages.heudiconv
- python313Packages.pyunpack
- python314Packages.patool
- python314Packages.pyunpack

---

python314Packages.datalad
<pre>datalad/core/distributed/tests/test_push.py:106
datalad/core/distributed/tests/test_push.py:106
  /build/source/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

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
FAILED datalad/downloaders/tests/test_http.py::test_server_error_retry - AssertionError: Test took 1.3s, expected &lt; 1s (is sleep mocked?)
= 1 failed, 1119 passed, 98 skipped, 3 xfailed, 2 xpassed, 16 warnings in 514.14s (0:08:34) =</pre>
