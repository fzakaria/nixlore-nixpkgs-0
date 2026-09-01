From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: 0.4.3 -> 0.5.0
Date: Tue, 01 Sep 2026 22:33:52 +0000
Message-ID: <558553.c5501333343@nixpkgs.nixlore.dev>
In-Reply-To: <558553@nixpkgs.nixlore.dev>
References: <558553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558553#issuecomment-5501333343
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Self merging your own PR less than 2 hours after creation without waiting for the maintainer (me) to review.

The package was broken for quite a while. This was also detected with #554025 and #558382. For #558382 I decided to get the package to build again.

Was it quickly merged? Yes. Could it have been marked as broken? Would properly been the better way.  

> Without building it on any platform other than x86_64-linux.

I can't remember that this is a hard requirement. For most package maintainers is not really feasible to track down the complete chain of failures through the community builders for multiple platforms.

> Especially since I already have a pr open for this at https://github.com/NixOS/nixpkgs/pull/552696.

That PR seems stale. My bad that I overlooked this.

> I mean I get that self merging is not always bad, but for a leaf package like dirsearch, a package that you could easily overlay locally?

That's a workaround and not a fix for a package we provide via nixpkgs.
