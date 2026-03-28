From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pypdf: 6.8.0 -> 6.9.2
Date: Sat, 28 Mar 2026 23:42:48 +0000
Message-ID: <504529.r4026157006@nixpkgs.nixlore.dev>
In-Reply-To: <504529@nixpkgs.nixlore.dev>
References: <504529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504529#pullrequestreview-4026157006
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Should be acceptable for the release, I don't see any obvious breaking changes in the [changelog](https://github.com/py-pdf/pypdf/blob/6.9.2/CHANGELOG.md)
- Verified that the package builds on `x86_64-linux`
- Verified that the [usage example](https://github.com/py-pdf/pypdf/blob/6.9.2/README.md#usage) works for `python3Packages.pypdf` on `x86_64-linux` when applied to an [example PDF file](https://www.nlbk.niedersachsen.de/download/164891/Test-pdf_3.pdf)

Reviewed-by: thunze <thunze@users.noreply.github.com>
