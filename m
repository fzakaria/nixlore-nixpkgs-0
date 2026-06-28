From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system core concepts revision
Date: Sun, 28 Jun 2026 13:58:12 +0000
Message-ID: <536060.c4826317302@nixpkgs.nixlore.dev>
In-Reply-To: <536060@nixpkgs.nixlore.dev>
References: <536060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536060#issuecomment-4826317302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as IMO that is also important

I agree, but they're not interdependent improvements.

The intersection of both issues is, I think:
- that `subconfiguration`/`evalConfiguration` continue to have a `class` parameter.
  I considered that implied, but I'll call it out in the potential "new composition" refactor.
- some migration work could be performed at the same time. I'd consider that a questionable benefit except for rather small projects, reducing the frequency of code changes, but not the total work.
