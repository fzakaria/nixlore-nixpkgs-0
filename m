From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: add patches
Date: Thu, 07 May 2026 02:16:49 +0000
Message-ID: <517316.c4393697532@nixpkgs.nixlore.dev>
In-Reply-To: <517316@nixpkgs.nixlore.dev>
References: <517316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517316#issuecomment-4393697532
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517316 --checkout commit --package xdg-utils --package python3Packages.python-magic`
Commit: `501aab04c33c6ee23503d8d72a4ac225b9be1acb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python3Packages.python-magic
- python3Packages.python-magic.dist (python3Packages.python-magic.dist.dist)

  :white_check_mark: 1 package built:

- xdg-utils

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python3Packages.python-magic
- python3Packages.python-magic.dist (python3Packages.python-magic.dist.dist)

  :white_check_mark: 1 package built:

- xdg-utils

---

Error logs: `x86_64-linux`

python3Packages.python-magic
<pre>                b&#x27;\xce\xbb&#x27;: &#x27;text/plain&#x27;,
            })

test/python_magic_test.py:92:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/python_magic_test.py:53: in assert_values
    self.assertIn(value, expected_value)
E   AssertionError: &#x27;application/vnd.apache.parquet&#x27; not found in (&#x27;application/octet-stream&#x27;,)
=============================== warnings summary ===============================
test/libmagic_test.py::MagicTestCase::test_detect_from_content
test/libmagic_test.py::MagicTestCase::test_detect_from_filename
test/libmagic_test.py::MagicTestCase::test_detect_from_fobj
  /build/source/magic/__init__.py:437: PendingDeprecationWarning: Using compatibility mode with libmagic&#x27;s python binding. See https://github.com/ahupp/python-magic/blob/master/COMPAT.md for details.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/python_magic_test.py::MagicTest::test_descriptions - AssertionError: &#x27;Apache Parquet file&#x27; not found in (&#x27;Apache Parquet&#x27;, &#x27;Par ...
FAILED test/python_magic_test.py::MagicTest::test_mime_types - AssertionError: &#x27;application/vnd.apache.parquet&#x27; not found in (&#x27;application...
============= 2 failed, 16 passed, 2 skipped, 3 warnings in 0.11s ==============</pre>

---

Error logs: `aarch64-linux`

python3Packages.python-magic
<pre>                b&#x27;\xce\xbb&#x27;: &#x27;text/plain&#x27;,
            })

test/python_magic_test.py:92:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/python_magic_test.py:53: in assert_values
    self.assertIn(value, expected_value)
E   AssertionError: &#x27;application/vnd.apache.parquet&#x27; not found in (&#x27;application/octet-stream&#x27;,)
=============================== warnings summary ===============================
test/libmagic_test.py::MagicTestCase::test_detect_from_content
test/libmagic_test.py::MagicTestCase::test_detect_from_filename
test/libmagic_test.py::MagicTestCase::test_detect_from_fobj
  /build/source/magic/__init__.py:437: PendingDeprecationWarning: Using compatibility mode with libmagic&#x27;s python binding. See https://github.com/ahupp/python-magic/blob/master/COMPAT.md for details.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/python_magic_test.py::MagicTest::test_descriptions - AssertionError: &#x27;Apache Parquet file&#x27; not found in (&#x27;Apache Parquet&#x27;, &#x27;Par ...
FAILED test/python_magic_test.py::MagicTest::test_mime_types - AssertionError: &#x27;application/vnd.apache.parquet&#x27; not found in (&#x27;application...
============= 2 failed, 16 passed, 2 skipped, 3 warnings in 0.14s ==============</pre>
