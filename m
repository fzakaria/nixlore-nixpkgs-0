From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Don't stabilize fetchpatch GitHub compare URLs, mostly revert #509752
Date: Wed, 15 Apr 2026 05:18:54 +0000
Message-ID: <510147.c4249431560@nixpkgs.nixlore.dev>
In-Reply-To: <510147@nixpkgs.nixlore.dev>
References: <510147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510147#issuecomment-4249431560
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused, why would there be a difference between fetchpatch and fetchpatch2 in what output they get from urls? I thought they mostly differed in what post-processing is done. Not what is fetched (which is determined by the web server). But maybe I'm missing something obvious here.
