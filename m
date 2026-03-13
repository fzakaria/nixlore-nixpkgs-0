From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Fri, 13 Mar 2026 18:20:07 +0000
Message-ID: <497957.c4057131419@nixpkgs.nixlore.dev>
In-Reply-To: <497957@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#issuecomment-4057131419
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see the point in adding KiABom to this pull request to.

If you want your PRs to be merged, it helps if you make life easier for reviewers.

I don't think there's any documentation for this, but in practice you want PRs for new packages to build and be usable by themselves. If `KiABom` is your goal, it's best to publish it with all of its supporting packages (that aren't already in `master`).

P.S. I noticed you have quite a few unmerged PRs. If you want to change that, I suggest you might find and fix broken packages for few months. It will build the community of maintainers who know and are willing to work with you. Take a look at https://zh.fail/ and https://malob.github.io/nix-review-tools-reports/ to find packages to fix.
