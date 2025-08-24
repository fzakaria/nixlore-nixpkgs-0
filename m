From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 15:36:36 +0000
Message-ID: <436020.c3218193894@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3218193894
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not think a snapshot from cgit has been pre-compiled.  Compared to the tarball from the mirror, there is no `.elc` files in the tarball.

As far as I remember, a long time ago a change in some internal subroutine of Git modified the checksums of resulting artifacts, causing a noticeable hullabaloo:

https://github.blog/open-source/git/update-on-the-future-stability-of-source-code-archives-and-hashes/

This is not the same as "injecting a backdoor after two years building trust", but it still qualifies as "another thing affecting the source provenance".

Nonetheless, as I said before, this will not affect the current state of things.
