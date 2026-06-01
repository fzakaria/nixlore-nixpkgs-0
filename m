From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.sglang: init at 0.5.12.post1
Date: Mon, 01 Jun 2026 02:32:41 +0000
Message-ID: <525141.c4589119785@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141#issuecomment-4589119785
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> * I get that it was easier to iterate in a single PR, but it would be easier to split it up (if possible)

Yes, there's not technical reason not to split it.  It's simply easier to leverage cache if everything is in one PR.

> * For all packages where you don't run the tests, it's preferable to explicitly set `doCheck = false`, along with a comment explaining why ("no tests", "tests require a GPU", etc.)

I'll investigate those without comments, but most of them are because there's no tests.

> * I'm already working on FA4 in #525633, so let's handle this one separately

Please see my comments there.
