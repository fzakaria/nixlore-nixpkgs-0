From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-25.11] python3Packages.pymupdf: 1.26.7 -> 1.27.2
Date: Sun, 12 Apr 2026 21:09:14 +0000
Message-ID: <508692.r4095715147@nixpkgs.nixlore.dev>
In-Reply-To: <508692@nixpkgs.nixlore.dev>
References: <508692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508692#pullrequestreview-4095715147
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Should be acceptable for the release as there are no obvious breaking changes listed in the changelog (except "Removed support for mupdf < 1.26", but we're on 1.26.10)
- Additionally disabling the tests `test_4599` and `test_4790` _should_ be fine
  - [1.27.1 changelog](https://github.com/pymupdf/PyMuPDF/releases/tag/1.27.1) states pymupdf only removed support for mupdf <1.26, not ≤1.26
- Verified that all of `python3{12,13,14}Packages.pymupdf` build on `x86_64-linux`
  - See the nixpkgs-review result for other platforms
- Verified that the [usage example](https://github.com/pymupdf/PyMuPDF/blob/1.27.2/README.md#usage) works with a [test PDF file](https://www.nlbk.niedersachsen.de/download/164891/Test-pdf_3.pdf.pdf) and `python3Packages.pymupdf` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
