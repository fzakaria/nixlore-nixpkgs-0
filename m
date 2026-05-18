From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-pylint: fix tests with newer pytest
Date: Mon, 18 May 2026 22:10:24 +0000
Message-ID: <521575.r4314326835@nixpkgs.nixlore.dev>
In-Reply-To: <521575@nixpkgs.nixlore.dev>
References: <521575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521575#pullrequestreview-4314326835
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.pytest-pylint` build on `x86_64-linux`
- Nit: It would've been nice to preserve the commit message and authorship information from the proposed upstream commit in the vendored patch for context (compare to the [proposed upstream patch](https://github.com/carsongee/pytest-pylint/commit/6a8b9e7ee78da7e2e65fca536b9affd6bda7d69b.patch)), but I'd say this isn't _that_ important here since you've linked the PR.

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
