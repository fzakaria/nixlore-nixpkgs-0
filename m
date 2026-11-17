From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.citeproc-py-styles: 0.1.6 -> 0.2.0
Date: Tue, 17 Nov 2026 00:53:22 +0000
Message-ID: <589247.c6934258197@nixpkgs.nixlore.dev>
In-Reply-To: <589247@nixpkgs.nixlore.dev>
References: <589247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589247#issuecomment-6934258197
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589247`
Commit: `a039ed305111106b47bcdb532dbe47f577391236`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  ✅ 4 packages built:

- python314Packages.citeproc-py-styles
- python313Packages.citeproc-py-styles
- python313Packages.citeproc-py
- python314Packages.citeproc-py

---

python314Packages.duecredit
<pre>E   AssertionError: Regex pattern did not match.
E     Expected regex: &#x27;Unknown formatter&#x27;
E     Actual message: &quot;&#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15hra2jv2cb1fpkvbfk995-python3.14-citeproc-py-0.12.1/lib/python3.14/site-packages/citeproc/data/styles). To access more styles, install the citeproc-py-styles package with: pip install citeproc-py-styles&quot;
============================= slowest 10 durations =============================
0.13s call     duecredit/tests/test_api.py::test_noincorrect_import_if_no_lxml
0.01s call     duecredit/tests/test_injections.py::test_injector_del
0.01s call     duecredit/tests/test_io.py::test_text_output
0.01s call     duecredit/tests/test_injections.py::test_injector_delayed_del
0.01s call     duecredit/tests/test_injections.py::test_cover_our_injections

(5 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED duecredit/tests/test_io.py::test_text_output - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_text_output_dump_formatting - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_format_bibtex_zenodo_doi - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_format_bibtex_with_utf_characters - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_format_bibtex_html_formatter - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_format_bibtex_rst_formatter - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/c7zpakgg0q15...
FAILED duecredit/tests/test_io.py::test_format_bibtex_invalid_formatter - AssertionError: Regex pattern did not match.
============ 7 failed, 53 passed, 18 skipped, 1 deselected in 0.58s ============</pre>

python313Packages.duecredit
<pre>    with pytest.raises(ValueError, match=&quot;Unknown formatter&quot;):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AssertionError: Regex pattern did not match.
E     Expected regex: &#x27;Unknown formatter&#x27;
E     Actual message: &quot;&#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4frgfy8g8775d1b9ymy58-python3.13-citeproc-py-0.12.1/lib/python3.13/site-packages/citeproc/data/styles). To access more styles, install the citeproc-py-styles package with: pip install citeproc-py-styles&quot;
============================= slowest 10 durations =============================
0.10s call     duecredit/tests/test_api.py::test_noincorrect_import_if_no_lxml
0.01s call     duecredit/tests/test_io.py::test_text_output
0.01s call     duecredit/tests/test_injections.py::test_injector_del

(7 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED duecredit/tests/test_io.py::test_text_output - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_text_output_dump_formatting - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_format_bibtex_zenodo_doi - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_format_bibtex_with_utf_characters - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_format_bibtex_html_formatter - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_format_bibtex_rst_formatter - ValueError: &#x27;harvard1&#x27; not found in bundled styles (/nix/store/qra02azg13x4...
FAILED duecredit/tests/test_io.py::test_format_bibtex_invalid_formatter - AssertionError: Regex pattern did not match.
============ 7 failed, 53 passed, 18 skipped, 1 deselected in 0.46s ============</pre>
