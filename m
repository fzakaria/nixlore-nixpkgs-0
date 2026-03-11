From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.7.0 -> 6.8.0
Date: Wed, 11 Mar 2026 20:09:14 +0000
Message-ID: <493053.r3932253068@nixpkgs.nixlore.dev>
In-Reply-To: <493053@nixpkgs.nixlore.dev>
References: <493053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493053#pullrequestreview-3932253068
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changelog: https://github.com/py-pdf/pypdf/blob/6.8.0/CHANGELOG.md
Upstream diff: https://github.com/py-pdf/pypdf/compare/6.7.0...6.8.0

- PR diff LGTM
- Upstream changelog looks harmless to me
- Verified that all of `python3{12,13,14}Packages.pypdf` build on `x86_64-linux`
- Not seeing the build failures pointed out by r-ryantm after rebasing this PR on `master`, except `pdfding`, which is already broken on `master` (tested on `x86_64-linux`)
- Verified basic functionality of `python3Packages.pypdf` via the [usage example](https://github.com/py-pdf/pypdf/tree/6.8.0?tab=readme-ov-file#usage) and a [test PDF file](https://www.nlbk.niedersachsen.de/download/164891/Test-pdf_3.pdf) on `x86_64-linux`

This PR addresses the following issues opened by nixpkgs-security-tracker for pypdf:

- https://github.com/NixOS/nixpkgs/issues/494319
- https://github.com/NixOS/nixpkgs/issues/494381
- https://github.com/NixOS/nixpkgs/issues/494750
- https://github.com/NixOS/nixpkgs/issues/494751
- https://github.com/NixOS/nixpkgs/issues/496128
- https://github.com/NixOS/nixpkgs/issues/497595
- https://github.com/NixOS/nixpkgs/issues/498853

Reviewed-by: thunze <thunze@users.noreply.github.com>
