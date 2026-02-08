From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.md2pdf: 2.1.0 -> 3.1.0
Date: Sun, 08 Feb 2026 20:54:40 +0000
Message-ID: <488393.c3868250871@nixpkgs.nixlore.dev>
In-Reply-To: <488393@nixpkgs.nixlore.dev>
References: <488393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488393#issuecomment-3868250871
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488393`
Commit: `a27e93efdf2cea556856e05744a6963a54b5d521`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- md2pdf
- md2pdf.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist

---

Error logs: `x86_64-linux`

md2pdf
<pre>        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
------------------------------ Captured log call -------------------------------
WARNING  weasyprint:text.py:190 .notdef glyph rendered for Unicode string unsupported by fonts: &quot;👋&quot; (U+1F44B)
=========================== short test summary info ============================
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_and_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey Jane 👋\nID: 2&#x27;
========================= 3 failed, 24 passed in 2.44s =========================</pre>

python313Packages.md2pdf
<pre>        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
------------------------------ Captured log call -------------------------------
WARNING  weasyprint:text.py:190 .notdef glyph rendered for Unicode string unsupported by fonts: &quot;👋&quot; (U+1F44B)
=========================== short test summary info ============================
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_and_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey Jane 👋\nID: 2&#x27;
========================= 3 failed, 24 passed in 2.45s =========================</pre>

python314Packages.md2pdf
<pre>        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
------------------------------ Captured log call -------------------------------
WARNING  weasyprint:text.py:190 .notdef glyph rendered for Unicode string unsupported by fonts: &quot;👋&quot; (U+1F44B)
=========================== short test summary info ============================
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey John 👋\nID: 2&#x27;
FAILED tests/test_core.py::test_generate_pdf_with_jinja_frontmatter_and_context_input - AssertionError: assert &#x27;\x00H\x00e\x...00:\x00 \x002&#x27; == &#x27;Hey Jane 👋\nID: 2&#x27;
========================= 3 failed, 24 passed in 2.34s =========================</pre>
