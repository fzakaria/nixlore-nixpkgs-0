From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textract: init at 1.2.0
Date: Mon, 29 Jun 2026 09:40:41 +0000
Message-ID: <536070.c4831044708@nixpkgs.nixlore.dev>
In-Reply-To: <536070@nixpkgs.nixlore.dev>
References: <536070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536070#issuecomment-4831044708
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536070`
Commit: `21562c4dbc09263e4539eec90838bc143dab82e0`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- textract

---

textract
<pre>E   Python output differs from /nix/var/nix/builds/nix-97603-1408097154/source/tests/pdf/two_column.txt
E   Line counts: 390 vs 386
E   First difference at line 65:
E     Actual:   b&#x27;Number of publications&#x27;
E     Expected: b&#x27;Cumulative distribution Number of publications&#x27;
E
E   Actual output (first 3 lines):
E     1: b&#x27;Vol 465 | 3 June 2010 | doi:10.1038/nature09040&#x27;
E     2: b&#x27;LETTERS&#x27;
E     3: b&#x27;The role of mentorship in prote\xcc\x81ge\xcc\x81 performance&#x27;
E
E   Expected output (first 3 lines):
E     1: b&#x27;Vol 465 | 3 June 2010 | doi:10.1038/nature09040&#x27;
E     2: b&#x27;LETTERS&#x27;
E     3: b&#x27;The role of mentorship in prote\xcc\x81ge\xcc\x81 performance&#x27;
=========================== short test summary info ============================
SUBFAILED(method=&#x27;tesseract&#x27;, filename=&#x27;ocr_text.pdf&#x27;) tests/test_pdf.py::PdfTestCase::test_method_cli - AssertionError:
SUBFAILED(method=&#x27;tesseract&#x27;, filename=&#x27;ocr_text.pdf&#x27;) tests/test_pdf.py::PdfTestCase::test_method_python - AssertionError:
FAILED tests/test_pdf.py::PdfTestCase::test_two_column - AssertionError:
======= 3 failed, 16 passed, 98 deselected, 4 subtests passed in 12.13s ========</pre>
