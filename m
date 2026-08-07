From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 10:07:50 +0000
Message-ID: <548704.c5215669967@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215669967
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, if a package uses an OPTIONAL deprecated dependency, are you against to rollback the package with removed OPTIONAL deprecated dependency?

Not what i said. Rolling back individual packages (with the problematic dep removed) is fine. As long as triage, upstream coordination, maintainance burden etc does not fall on the people doing the cleanup. I.e., we should do exactly what we are doing, merge the drop and happily merge the individual reverts as they are opened.

> The point is that the end-users didn't receive any deprecation warnings during the nixos rebuild process about these GTK packages

Yes, and this is because `meta.problems` is currently entirely unusable. The people spearheading that effort burnt out and left, *because* it is incredibly hard to push any effort to clean up the garbage we have accumulated.
