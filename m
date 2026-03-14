From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pypdf: 6.7.0 -> 6.8.0
Date: Sat, 14 Mar 2026 14:12:42 +0000
Message-ID: <499716.r3948890388@nixpkgs.nixlore.dev>
In-Reply-To: <499716@nixpkgs.nixlore.dev>
References: <499716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499716#pullrequestreview-3948890388
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Not seeing any obvious breaking changes in the release notes, so I'd say this is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)
- Verified that all of `python3{12,13}Packages.pypdf` build on `x86_64-linux`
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
