From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patchright: fix build by correcting pyproject.toml
Date: Wed, 29 Jul 2026 19:12:12 +0000
Message-ID: <546804.c5122391528@nixpkgs.nixlore.dev>
In-Reply-To: <546804@nixpkgs.nixlore.dev>
References: <546804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546804#issuecomment-5122391528
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes no sense. The repo doesn't actually contain the patchright package, does it?

It's published as a package (pypi), loaded like a package (requires.txt), etc.

patchright is only mentioned in crawl4ai (removed dependency, but it's used in the install phase). I move to drop it here and inline it there.
