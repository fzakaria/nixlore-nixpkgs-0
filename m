From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 20:27:58 +0000
Message-ID: <513348.c4330229854@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330229854
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uncertain what the motivation for the collection of zsh related manpages was to split them into a number of sections, yet
zsh(1) is an index page to 16 other manpages, including zshall(1), which appears to be large combination of all the sectioned manpages for zsh.
Would such an approach remove NixOS's uniqueness in regard to the  large configuration.nix(5) and possibly improve the overall situation?

With "more examples" I meant providing (at least) one more example, i.e. `configuration.nix.5`, to upstream, which, as far as I know, they are unaware of.

@pSub as the currently listed maintainer of the groff nixpkgs, what's your take on this?
