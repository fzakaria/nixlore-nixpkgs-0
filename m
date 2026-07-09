From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Thu, 09 Jul 2026 23:45:10 +0000
Message-ID: <513143.c4930564783@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4930564783
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting changes merged into nixpkgs is a real struggle. At this point I'm almost hoping a CVE turns up - at least then there'd be a reason to ping someone and finally land a PR, instead of waiting months on merge criteria that are never quite spelled out. And if this is what it's like for browsers, it's not hard to imagine how things go for less popular packages.

A brave version update just got merged 9 hours ago, and I was just about to check for / create a PR for the new version that released today. So we have the CVEs covered.


In the interest of moving things along, I'll be blunt.

What I meant before, just didn't state as bluntly, is that I do not want the nightly and beta versions of brave merged. That's more stuff to upkeep, I will not ever use it, and it's probably going to end up being my problem if it goes wrong.

Since the brave-origin-stable releases are tied directly to the brave-stable releases, that should be close to zero maintenance overhead, and I am okay with just adding that. I might even try using that version.


edit: No offense intended to anyone who has worked, or will work on this package. People come and go, and that's fine. When i say it'll probably end up being my problem, It's just that I'm the one who's stuck it out the longest so far. I also appreciate that the PR comes with a new maintainer :)
