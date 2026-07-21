From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awkward-cpp: enable tests
Date: Tue, 21 Jul 2026 22:07:11 +0000
Message-ID: <543369.c5039516447@nixpkgs.nixlore.dev>
In-Reply-To: <543369@nixpkgs.nixlore.dev>
References: <543369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543369#issuecomment-5039516447
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543369`
Commit: `15326b8605fe47eba6fc92a462f35375dedecee9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mplhep
- python314Packages.mplhep

  :white_check_mark: 10 packages built:

- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-pandas
- python313Packages.correctionlib
- python313Packages.uproot
- python314Packages.awkward
- python314Packages.awkward-cpp
- python314Packages.awkward-pandas
- python314Packages.correctionlib
- python314Packages.uproot

---

python313Packages.mplhep
<pre>  /build/source/tests/test_basic.py:17: DeprecationWarning: The chararray class is deprecated and will be removed in a future release. Use an ndarray with a string or bytes dtype instead.
    from numpy.char import chararray

tests/test_basic.py::test_histplot_hist_flow[variances]
tests/test_basic.py::test_histplot_hist_flow[no_variances]
  /build/source/tests/test_basic.py:202: UserWarning: No artists with labels found to put in legend.  Note that artists whose label start with an underscore are ignored when legend() is called with no argument.
    axs[0].legend()

tests/test_basic.py::test_histplot_uproot_flow
  /build/source/tests/test_basic.py:245: UserWarning: No artists with labels found to put in legend.  Note that artists whose label start with an underscore are ignored when legend() is called with no argument.
    axs[0].legend()

tests/test_dune.py: 8 warnings
tests/test_styles.py: 18 warnings
  &lt;frozen _collections_abc&gt;:991: MatplotlibDeprecationWarning: The text.hinting_factor rcParam was deprecated in Matplotlib 3.11 and will be removed in 3.13.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_styles.py::test_label_config[pdf] - AttributeError: &#x27;FigureCanvasBase&#x27; object has no attribute &#x27;get_renderer&#x27;
============ 1 failed, 131 passed, 44 skipped, 32 warnings in 6.36s ============</pre>

python314Packages.mplhep
<pre>  /build/source/tests/test_basic.py:17: DeprecationWarning: The chararray class is deprecated and will be removed in a future release. Use an ndarray with a string or bytes dtype instead.
    from numpy.char import chararray

tests/test_basic.py::test_histplot_hist_flow[variances]
tests/test_basic.py::test_histplot_hist_flow[no_variances]
  /build/source/tests/test_basic.py:202: UserWarning: No artists with labels found to put in legend.  Note that artists whose label start with an underscore are ignored when legend() is called with no argument.
    axs[0].legend()

tests/test_basic.py::test_histplot_uproot_flow
  /build/source/tests/test_basic.py:245: UserWarning: No artists with labels found to put in legend.  Note that artists whose label start with an underscore are ignored when legend() is called with no argument.
    axs[0].legend()

tests/test_dune.py: 8 warnings
tests/test_styles.py: 18 warnings
  &lt;frozen _collections_abc&gt;:975: MatplotlibDeprecationWarning: The text.hinting_factor rcParam was deprecated in Matplotlib 3.11 and will be removed in 3.13.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_styles.py::test_label_config[pdf] - AttributeError: &#x27;FigureCanvasBase&#x27; object has no attribute &#x27;get_renderer&#x27;
============ 1 failed, 131 passed, 44 skipped, 32 warnings in 6.49s ============</pre>
