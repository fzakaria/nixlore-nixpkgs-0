From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopandas: 1.1.4 -> 1.2.0
Date: Sat, 07 Nov 2026 23:54:53 +0000
Message-ID: <584702.c6714714593@nixpkgs.nixlore.dev>
In-Reply-To: <584702@nixpkgs.nixlore.dev>
References: <584702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584702#issuecomment-6714714593
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've also been looking into updating geopandas in #584622, but your PR is more complete.

It might theoretically be an option to move just the Shapely fix to a separate staging PR as the update itself can go against master. Would need a temporary workaround in master until staging lands.
