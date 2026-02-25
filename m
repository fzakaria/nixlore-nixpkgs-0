From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Wed, 25 Feb 2026 20:08:27 +0000
Message-ID: <493853.c3961737838@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-3961737838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An alternative solution could be to make the warnings actionable by adding other way aliases on stable.
> So instead of backporting package renames we would create `newname = oldname;` aliases on stable for all `oldname = warnAlias "beep boop" newname;` aliases on unstable.

Yes, that makes more sense.
