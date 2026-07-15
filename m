From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.expect: 5.45.4 -> 6.0a1
Date: Wed, 15 Jul 2026 11:25:22 +0000
Message-ID: <514653.c4979990042@nixpkgs.nixlore.dev>
In-Reply-To: <514653@nixpkgs.nixlore.dev>
References: <514653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514653#issuecomment-4979990042
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  
The original expect repository [is not maintained anymore](https://sourceforge.net/p/expect/bugs/107/) and is not compatible with Tcl 9. I'd like to make Tcl 9 the default soon because [Tcl 8 is now end-of-life](https://sourceforge.net/p/tcl/mailman/message/59333692/).

This fork is from a trusted member of the community and new development will most likely converge there.

Yes, it's an alpha of a major version, but it's "only" a compatibility release, and we are far from the next nixos stable release. I think updating is better than staying on the abandoned 5.x and holding back other packages. If we find any issues we can revert as you did or get them fixed.

Sorry for the breakage, I should have tested this more. I'll add dejagnu as a passthru.test and launch a bigger rebuild on the community builder for the next iteration.
