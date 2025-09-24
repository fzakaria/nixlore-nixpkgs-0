From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sepaxml: 2.6.2 -> 2.7.0
Date: Wed, 24 Sep 2025 06:17:37 +0000
Message-ID: <441166.c3326700508@nixpkgs.nixlore.dev>
In-Reply-To: <441166@nixpkgs.nixlore.dev>
References: <441166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441166#issuecomment-3326700508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I explicitly tried to build `pretix` on master and it failed. So it was certainly not wrong, at least from what I was seeing...

But I think I know what happened - I accidentally checked out `staging-next` at some point, and I think I tried to build it there instead of master. Because it is still failing on staging-next right now.

Sorry about that.

Edit: Correction, this is *still* failing on master for me, see https://github.com/NixOS/nixpkgs/pull/440363#issuecomment-3326747816
