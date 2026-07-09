From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Thu, 09 Jul 2026 21:22:15 +0000
Message-ID: <513143.c4929649037@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4929649037
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't really tell if one of the maintainers is a committer, but I gonna repeat my concern of #511131 here as well just in case:
> 
> > Browsers are security-critical. Librewolf has recently been flagged as vulnerable just for not having a committer as maintainer.
> > Might be wise to look for one here as well. Otherwise security updates might not get merged in reasonable time.
> 
> The silence in both mentioned and this PR kinda proves this point too

Getting changes merged into nixpkgs is a real struggle. At this point I'm almost hoping a CVE turns up - at least then there'd be a reason to ping someone and finally land a PR, instead of waiting months on merge criteria that are never quite spelled out. And if this is what it's like for browsers, it's not hard to imagine how things go for less popular packages.
