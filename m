From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-unrar: fix build error
Date: Tue, 25 Aug 2026 06:30:34 +0000
Message-ID: <556246.c5406456442@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246#issuecomment-5406456442
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was meaning to look into this, I wasn't sure what the proper fix would be, changing the package to `python3Packages.unrar` seemed like a bad idea since in certain situations it could overlap with `unrar`, but disabling the check also seemed like it would be frowned upon.

This seems like a good compromise, if I'm understanding correctly, the package is still referenced by `python3Packages.python-unrar` and it's just the internal package name that is effected?
