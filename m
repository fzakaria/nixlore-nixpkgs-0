From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-ta: remove
Date: Wed, 15 Jul 2026 13:48:29 +0000
Message-ID: <542195.r4704697604@nixpkgs.nixlore.dev>
In-Reply-To: <542195@nixpkgs.nixlore.dev>
References: <542195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542195#pullrequestreview-4704697604
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Whoops, I missed that this is not at the top-level.
This will break eval if you put it here, just drop the line entirely.

Also commit/PR title should be `python3Packages.pandas-ta: ...`
