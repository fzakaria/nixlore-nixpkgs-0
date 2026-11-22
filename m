From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lastbook: init at 1.1.13
Date: Sun, 22 Nov 2026 06:22:50 +0000
Message-ID: <591568.r6010749874@nixpkgs.nixlore.dev>
In-Reply-To: <591568@nixpkgs.nixlore.dev>
References: <591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591568#pullrequestreview-6010749874
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

under the policies set forth in https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package, i don't think this package is suitable for inclusion in nixpkgs yet. notably, we have some requirements for relevancy, and it seems like the entirety of the *open source* history for this software began nine days ago (and then involves some ≈100k lines of largely claude-written code). while the package may have been developed in private, or whatever else was going on here, we generally expect some demonstration of longevity so we know the project won't go back to being unmaintained in two months. thus, i do not think this is mergeable now and am closing this pr. if the software is still maintained some months from now and has an active community, this may be appropriate for reconsideration in a new pr.
