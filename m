From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 10:19:12 +0000
Message-ID: <548704.c5215773221@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215773221
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should do exactly what we are doing, merge the drop and happily merge the individual reverts as they are opened.
>
Yes but this removal causes issues on maintainers: I was maintainer of several GTK themes. After this massive removal, now I am forced to recreate individual PRs and test them. But currently I don't have time at all to do that for the next months. It means that, if noone takes care of them, those GTK themes will remain unavailable and the related end-users NixOS systems based on them broken.

The guy that hard-removed the GTK packages didn't consider that us, as maintainers, cannot spend too much time on rolling back the process they broke. We are asking just to be a bit more responsible of their own actions.
