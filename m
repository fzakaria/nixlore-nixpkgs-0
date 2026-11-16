From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 26.05] python3Packages.certifi: 2026.01.04 -> 2026.10.23
Date: Mon, 16 Nov 2026 16:21:02 +0000
Message-ID: <587215.c6922151099@nixpkgs.nixlore.dev>
In-Reply-To: <587215@nixpkgs.nixlore.dev>
References: <587215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587215#issuecomment-6922151099
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's mostly just no reason to. when taking updates on the stable channel, we always have to be more cautious than when taking those same changes on the unstable channel, since we worry about breakage. this is especially true for big rebuilds, as it's much harder to assess. that doesn't necessarily apply here, because the diff is basically ≈just to the database: https://github.com/certifi/python-certifi/compare/2026.01.04...2026.10.23. but then, if an update doesn't *do* anything for us, there's just not a ton of reason to take it on stable. there's no feature addition or bug fixes or anything, so it's just taking an update for an update's sake.
