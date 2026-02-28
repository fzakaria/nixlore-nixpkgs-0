From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypyllant: 0.9.9 -> 0.9.10
Date: Sat, 28 Feb 2026 08:06:54 +0000
Message-ID: <494788.c3976636351@nixpkgs.nixlore.dev>
In-Reply-To: <494788@nixpkgs.nixlore.dev>
References: <494788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494788#issuecomment-3976636351
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the downstream myPyllant Home Assistant component fails to build with this version bump.

I opened #495118 to fix this. I also relaxed the version constraints in the myPyllant component in hopes that future automated updates would go through more easily.
