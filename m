From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Fri, 06 Nov 2026 12:20:38 +0000
Message-ID: <583977.c6684686370@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6684686370
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @marienz.

I’m having issues accessing savannah right now[^1], so I can’t comment on the actual payload of the patches.

With that out of the way, I just noticed that you mention that `loaddefs-gen-compressed-el.patch` fixes something that `loaddefs-gen-full-path.patch` exposes. If that’s the case, consider if it would make sanse to apply them in the same order. (I was recently reminded that a patch can depend on others being applied previously). At any rate, consider this just a suggestion on my part; if the patches are actually orthogonal, it doesn’t matter much the order in which they are applied.

I had been doing my typst'ing with neovim, pending the integration with Doom. Glad to see that the pieces are falling into place,

Thanks for taking care of this!

[^1]: Getting either a “No repositories found” message, or a server error.
