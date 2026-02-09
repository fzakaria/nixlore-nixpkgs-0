From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.md2pdf: 2.1.0 -> 3.1.0
Date: Mon, 09 Feb 2026 06:53:17 +0000
Message-ID: <488393.c3869708629@nixpkgs.nixlore.dev>
In-Reply-To: <488393@nixpkgs.nixlore.dev>
References: <488393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488393#issuecomment-3869708629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488393`
Commit: `2eae58c2bd9f7ed8b93d4f25d721529fad1aa846`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.md2pdf
- python313Packages.md2pdf.dist

  :white_check_mark: 4 packages built:

- md2pdf
- md2pdf.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist

---

Error logs: `x86_64-linux`

python313Packages.md2pdf
<pre>
Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
        /var/cache/fontconfig
        /homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_generate_pdf_with_watch_and_css - AssertionError: assert False
================= 1 failed, 23 passed, 3 deselected in 14.45s ==================
───────────────────────────────────────────────────── 2026-02-09 06:51:23.798851</pre>
