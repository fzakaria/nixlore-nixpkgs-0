From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmdstan: 2.36.0 -> 2.37.0
Date: Tue, 23 Sep 2025 15:57:37 +0000
Message-ID: <439670.c3324632000@nixpkgs.nixlore.dev>
In-Reply-To: <439670@nixpkgs.nixlore.dev>
References: <439670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439670#issuecomment-3324632000
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439670`
Commit: `b1565f273f1fcb3f4850d817e2765a7d5dd04b43`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist

  :white_check_mark: 2 packages built:

- cmdstan
- stanc

---

Error logs: `x86_64-linux`

python312Packages.cmdstanpy
<pre>
test/test_model.py:124
  /build/source/test/test_model.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(before=&quot;test_model_good&quot;)

test/test_sample.py:2054
  /build/source/test/test_sample.py:2054: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(before=&quot;test_no_xarray&quot;)

test/test_utils.py:650
  /build/source/test/test_utils.py:650: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(-1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_log_prob.py::test_lp_good[None-expected2-expected_unadjusted2] - AssertionError: assert &#x27;-7.0214668&#x27; == &#x27;-7.02147&#x27;
FAILED test/test_pathfinder.py::test_pathfinder_outputs - assert (1232, 4) == (1232, 3)
FAILED test/test_pathfinder.py::test_pathfinder_no_psis - assert (4000, 4) == (4000, 3)
FAILED test/test_pathfinder.py::test_pathfinder_no_lp_calc - assert (4000, 4) == (4000, 3)
= 4 failed, 263 passed, 4 skipped, 8 deselected, 4 warnings in 515.85s (0:08:35) =</pre>

python313Packages.cmdstanpy
<pre>
test/test_model.py:124
  /build/source/test/test_model.py:124: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(before=&quot;test_model_good&quot;)

test/test_sample.py:2054
  /build/source/test/test_sample.py:2054: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(before=&quot;test_no_xarray&quot;)

test/test_utils.py:650
  /build/source/test/test_utils.py:650: PytestUnknownMarkWarning: Unknown pytest.mark.order - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.order(-1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_log_prob.py::test_lp_good[None-expected2-expected_unadjusted2] - AssertionError: assert &#x27;-7.0214668&#x27; == &#x27;-7.02147&#x27;
FAILED test/test_pathfinder.py::test_pathfinder_outputs - assert (1232, 4) == (1232, 3)
FAILED test/test_pathfinder.py::test_pathfinder_no_psis - assert (4000, 4) == (4000, 3)
FAILED test/test_pathfinder.py::test_pathfinder_no_lp_calc - assert (4000, 4) == (4000, 3)
= 4 failed, 263 passed, 4 skipped, 8 deselected, 4 warnings in 515.12s (0:08:35) =</pre>
