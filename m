From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.38
Date: Sat, 29 Nov 2025 04:00:20 +0000
Message-ID: <465960.c3590965388@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960#issuecomment-3590965388
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azey7f Okay I apologize to bringing this back so soon..

No problem, I don't mind.

> > yes its a custom electron binary, its private for reasons I cannot say publicly, but it's not some made up reasons

That... doesn't give me much assurance. What "reasons [they] cannot say publicly" could there possibly be? The hayase-app/ui repo got taken down because of a DCMA claim, but I really doubt a custom electron build could in any way be related to that. I can't really think of anything else. And besides, why would a custom electron build even be needed?

> Why don't we trust them and thus hayase-app again? They are a pretty impressive FOSS dev with notable contributions to https://github.com/webtorrent/webtorrent .

> I also don't see why they shouldn't be allowed to have some proprietary secret sauce for their project, since every other proprietary binary package on nixpkgs has that.

I generally wouldn't trust any (even partially) closed source code created by a single person in the first place, and it being an undocumented binary executable that's included from a private repo because "cannot say publicly" is raising a lot of alarm bells in my head on top of that.

I still don't think the risk is worth it. Appimages are very easy to run on nixos without being packaged, and users who do trust the dev enough to do so can always just run those directly.

PS - reopening this since discussion is ongoing again.
