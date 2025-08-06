From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: 0.7.0 -> 0.7.1
Date: Wed, 06 Aug 2025 20:49:51 +0000
Message-ID: <431253.c3161565344@nixpkgs.nixlore.dev>
In-Reply-To: <431253@nixpkgs.nixlore.dev>
References: <431253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431253#issuecomment-3161565344
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> can you be more specific ?
> 
> > That sucks, nothing seems to work.
CI didn't build, ofborg doesn't work either. Luckily nixpkgs-review-gha did the trick.

> > So now we can have duplicate entries in cargo lock? Great!
I see that the cargoPatches section as well as the patch itself was removed as part of this commit. These were necessary to remove duplicate entries (with different versions) from the cargo.lock file. Otherwise the package did not build, but now it does, which is great.
