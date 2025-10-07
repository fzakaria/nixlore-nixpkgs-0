From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Tue, 07 Oct 2025 11:17:36 +0000
Message-ID: <441239.c3376437381@nixpkgs.nixlore.dev>
In-Reply-To: <441239@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#issuecomment-3376437381
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441239`
Commit: [`d3d38307266d047e4a5c8cf1473a94778a3b1416`](https://github.com/NixOS/nixpkgs/commit/d3d38307266d047e4a5c8cf1473a94778a3b1416) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3d38307266d047e4a5c8cf1473a94778a3b1416..pull/441239/head))
Merge: [`e2d07fde386ed5910d6aa696286b4d5c465b3044`](https://github.com/NixOS/nixpkgs/commit/e2d07fde386ed5910d6aa696286b4d5c465b3044)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18307691309

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mediawiki-langcodes
- python312Packages.mediawiki-langcodes.dist
- python312Packages.wikitextprocessor
- python312Packages.wikitextprocessor.dist
- python312Packages.wiktextract
- python312Packages.wiktextract.dist
- python313Packages.mediawiki-langcodes
- python313Packages.mediawiki-langcodes.dist
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.mediawiki-langcodes
- python312Packages.mediawiki-langcodes.dist
- python312Packages.wikitextprocessor
- python312Packages.wikitextprocessor.dist
- python312Packages.wiktextract
- python312Packages.wiktextract.dist
- python313Packages.mediawiki-langcodes
- python313Packages.mediawiki-langcodes.dist
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.wikitextprocessor
- python312Packages.wikitextprocessor.dist
- python312Packages.wiktextract
- python312Packages.wiktextract.dist
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist

  :white_check_mark: 4 packages built:

- python312Packages.mediawiki-langcodes
- python312Packages.mediawiki-langcodes.dist
- python313Packages.mediawiki-langcodes
- python313Packages.mediawiki-langcodes.dist

---

Error logs: `x86_64-darwin`

python312Packages.wikitextprocessor
<pre>=================================== FAILURES ===================================
__________________________ WikiProcTests.test_expr29 ___________________________

self = &lt;test_wikiprocess.WikiProcTests testMethod=test_expr29&gt;

    def test_expr29(self):
&gt;       self.parserfn(&quot;{{#expr:cos.1}}&quot;, &quot;0.9950041652780258&quot;)

tests/test_wikiprocess.py:799:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_wikiprocess.py:56: in parserfn
    self.assertEqual(ret, expected_ret)
E   AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
E   - 0.9950041652780257
E   ?                  ^
E   + 0.9950041652780258
E   ?                  ^
=========================== short test summary info ============================
FAILED tests/test_wikiprocess.py::WikiProcTests::test_expr29 - AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
================= 1 failed, 965 passed, 3 deselected in 30.76s =================</pre>

python313Packages.wikitextprocessor
<pre>    self.assertEqual(ret, expected_ret)
E   AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
E   - 0.9950041652780257
E   ?                  ^
E   + 0.9950041652780258
E   ?                  ^
=============================== warnings summary ===============================
tests/test_parserfns.py: 410 warnings
tests/test_wikiprocess.py: 62 warnings
  /nix/store/q32gac4lw1fvhvvzgka2llsz72a1m8ij-python3.13-dateparser-1.2.2/lib/python3.13/site-packages/dateparser/utils/strptime.py:94: DeprecationWarning: Parsing dates involving a day of month without a year specified is ambiguious
  and fails to parse leap day. The default behavior will change in Python 3.15
  to either always raise an exception or to use a different default year (TBD).
  To avoid trouble, add a specific year to the input &amp; format.
  See https://github.com/python/cpython/issues/70647.
    obj = datetime(*__strptime(date_string, format)[:-3])

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wikiprocess.py::WikiProcTests::test_expr29 - AssertionError: &#x27;0.9950041652780257&#x27; != &#x27;0.9950041652780258&#x27;
========== 1 failed, 965 passed, 3 deselected, 472 warnings in 29.73s ==========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- python312Packages.mediawiki-langcodes
- python312Packages.mediawiki-langcodes.dist
- python312Packages.wikitextprocessor
- python312Packages.wikitextprocessor.dist
- python312Packages.wiktextract
- python312Packages.wiktextract.dist
- python313Packages.mediawiki-langcodes
- python313Packages.mediawiki-langcodes.dist
- python313Packages.wikitextprocessor
- python313Packages.wikitextprocessor.dist
- python313Packages.wiktextract
- python313Packages.wiktextract.dist
