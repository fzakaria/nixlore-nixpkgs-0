From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-oxide: 0.3.38 -> 0.3.43
Date: Tue, 05 May 2026 19:59:22 +0000
Message-ID: <516821.c4382557427@nixpkgs.nixlore.dev>
In-Reply-To: <516821@nixpkgs.nixlore.dev>
References: <516821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516821#issuecomment-4382557427
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516821`
Commit: [`c50248404d3812d1bca8232b5a32fd14fe338caa`](https://github.com/NixOS/nixpkgs/commit/c50248404d3812d1bca8232b5a32fd14fe338caa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c50248404d3812d1bca8232b5a32fd14fe338caa..pull/516821/head))
Merge: [`751fb53de5dbc3f2c034015e7ffcc16ef9db73e5`](https://github.com/NixOS/nixpkgs/commit/751fb53de5dbc3f2c034015e7ffcc16ef9db73e5)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/25386349677

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

  :white_check_mark: 1 package built:

- pdf-oxide

---

Error logs: `x86_64-linux`

python313Packages.pdf-oxide
<pre>  /build/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /build/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /build/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /build/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 1.86s =============</pre>

python314Packages.pdf-oxide
<pre>  /build/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /build/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /build/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /build/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 1.87s =============</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

  :white_check_mark: 1 package built:

- pdf-oxide

---

Error logs: `aarch64-linux`

python313Packages.pdf-oxide
<pre>  /build/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /build/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /build/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /build/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 0.97s =============</pre>

python314Packages.pdf-oxide
<pre>  /build/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /build/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /build/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /build/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 0.96s =============</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

  :white_check_mark: 1 package built:

- pdf-oxide

---

Error logs: `x86_64-darwin`

python313Packages.pdf-oxide
<pre>  /nix/build/nix-5717-2849245801/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /nix/build/nix-5717-2849245801/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /nix/build/nix-5717-2849245801/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /nix/build/nix-5717-2849245801/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 4.47s =============</pre>

python314Packages.pdf-oxide
<pre>  /nix/build/nix-5717-2849245802/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /nix/build/nix-5717-2849245802/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /nix/build/nix-5717-2849245802/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /nix/build/nix-5717-2849245802/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============ 2 failed, 136 passed, 3 skipped, 8 warnings in 10.56s =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pdf-oxide
- python313Packages.pdf-oxide.dist
- python314Packages.pdf-oxide
- python314Packages.pdf-oxide.dist

  :white_check_mark: 1 package built:

- pdf-oxide

---

Error logs: `aarch64-darwin`

python313Packages.pdf-oxide
<pre>  /nix/build/nix-4117-2967239638/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /nix/build/nix-4117-2967239638/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /nix/build/nix-4117-2967239638/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /nix/build/nix-4117-2967239638/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 1.52s =============</pre>

python314Packages.pdf-oxide
<pre>  /nix/build/nix-4117-2967239639/source/tests/test_python.py:1614: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, profile=profile)

tests/test_python.py::test_extract_text_lines_with_profile
  /nix/build/nix-4117-2967239639/source/tests/test_python.py:1630: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(0, profile=profile)

tests/test_python.py::test_extract_words_profile_and_threshold
  /nix/build/nix-4117-2967239639/source/tests/test_python.py:1646: DeprecationWarning: extract_words() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_words_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    words = doc.extract_words(0, word_gap_threshold=1.5, profile=profile)

tests/test_python.py::test_extract_text_lines_profile_and_thresholds
  /nix/build/nix-4117-2967239639/source/tests/test_python.py:1660: DeprecationWarning: extract_text_lines() kwargs [&quot;region&quot;, &quot;word_gap_threshold&quot;, &quot;line_gap_threshold&quot;, &quot;profile&quot;] are deprecated and will move to a separate extract_text_lines_advanced method in a future release. The default API is now knob-free; pass the kwarg only if you genuinely need to override the spec-correct default.
    lines = doc.extract_text_lines(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_python_document_builder.py::test_version_is_038_or_newer - AssertionError: assert (False or False or False)
FAILED tests/test_python_document_builder.py::test_issue_401_two_embedded_fonts_save_encrypted - AssertionError: issue #401: two-font encrypted PDF (19203 B) is too small; ...
============= 2 failed, 136 passed, 3 skipped, 8 warnings in 1.53s =============</pre>
