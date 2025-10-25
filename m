From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat2: 0.13.5 -> 0.14.0
Date: Sat, 25 Oct 2025 22:44:44 +0000
Message-ID: <455074.c3447838233@nixpkgs.nixlore.dev>
In-Reply-To: <455074@nixpkgs.nixlore.dev>
References: <455074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455074#issuecomment-3447838233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455074`
Commit: `172eeeede55a664f4965c71f6db74b0f9d65a0cf`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- python312Packages.mat2
- python312Packages.mat2.dist

---

Error logs: `x86_64-linux`

mat2
<pre>    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarbz2
  /build/source/tests/test_libmat2.py:821: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_targz
  /build/source/tests/test_libmat2.py:786: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarxz
  /build/source/tests/test_libmat2.py:856: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestGetMeta::test_webp - AssertionError: b&#x27;Warning: [minor] Improper EXIF header&#x27; not found in b&#x27;[-]...
FAILED tests/test_libmat2.py::TestGetMeta::test_webp - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
============ 3 failed, 121 passed, 70 warnings in 69.15s (0:01:09) =============</pre>

python312Packages.mat2
<pre>    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarbz2
  /build/source/tests/test_libmat2.py:821: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_targz
  /build/source/tests/test_libmat2.py:786: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

tests/test_libmat2.py::TestCleaningArchives::test_tarxz
  /build/source/tests/test_libmat2.py:856: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    zout.extractall(path=tmp_dir)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestGetMeta::test_webp - AssertionError: b&#x27;Warning: [minor] Improper EXIF header&#x27; not found in b&#x27;[-]...
FAILED tests/test_libmat2.py::TestGetMeta::test_webp - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
============ 3 failed, 121 passed, 70 warnings in 69.33s (0:01:09) =============</pre>
