From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Thu, 30 Oct 2025 16:59:10 +0000
Message-ID: <457006.c3469046081@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#issuecomment-3469046081
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this PR is superseding #448754, I suggest that the three additional commits made on that PR be cherry-picked into yours to ensure that the changes made get implemented.

The commits by fabaff:
- Activate the tests for the package.
- Add the changelog to the 'meta'.
- Update the homepage in the `meta`
- Add `pythonImportsCheck` to the package.
