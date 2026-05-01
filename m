From: "tnmt" <tnmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roots: init at 0.4.1
Date: Fri, 01 May 2026 04:46:32 +0000
Message-ID: <514745.c4357863976@nixpkgs.nixlore.dev>
In-Reply-To: <514745@nixpkgs.nixlore.dev>
References: <514745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745#issuecomment-4357863976
X-GitHub-Login: tnmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for taking the time to leave such a detailed and considered review.

You are absolutely right that the bulk of this PR was produced with the help of generative AI, and it is also true that I had not read through `PULL_REQUEST_TEMPLATE.md`, the contribution guidelines, or the surrounding README files carefully enough before opening it.

Since your review, I have gone through `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md`, and the package naming conventions myself, and I have pushed follow-up commits to address what I believe were the most important concrete issues — rewriting the PR description so that it actually follows `PULL_REQUEST_TEMPLATE.md` (without the fabricated "package categories" item or the inaccurate testing claims), adding a small `passthru.tests` derivation in a separate `test.nix` along the lines of `hello`, and filling in `longDescription`. If you would prefer the history to be squashed or reorganised before any further review, I am happy to do that.

I fully understand if you would still rather wait for the AI-contribution policy discussion in #514587 to settle before this is considered for merge, and I have no objection to that. Even if this particular PR ends up not being merged, going through this review has been a genuinely useful learning experience for me, and I intend to keep using NixOS and Nix and to come back better prepared next time.

Thank you again for the feedback.
