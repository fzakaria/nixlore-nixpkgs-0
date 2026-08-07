From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 09:54:20 +0000
Message-ID: <548704.c5215542808@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215542808
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a whole RFC about this. We had a `meta.problems` field for this. We have `aliases.nix`. We have tracking issues open for two years or more. We have pinned issues. Fact of the matter is, half the tools we have are useless or stuck unfinished (e.g. https://github.com/NixOS/nixpkgs/issues/523712), and the other half of the tools is actively being used and people *still* complain about removals. The solution here isn't more tools or docs, but finishing what was already drafted for this particular issue. And in the meantime, *not* removing crusty garbage must not be the solution.

Also, imo unstable is explicitly a kind of warning channel. Something being dropped from unstable is a warning of it being dropped from the next stable unless reverted. Send reverts for anything you particularly care about, fix the problematic dependencies and become a maintainer. It must not be the responsibility of people driving a cleanup effort to keep stuff on life support. I am very much against rolling back the entire thing, because that is not helpful. Doing these removals early-ish in a release cycle allows particularly those reverts of things people still care about.
