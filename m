From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Thu, 16 Apr 2026 18:20:25 +0000
Message-ID: <510420.c4262434232@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4262434232
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think this deprecation was hasty and should be reverted ASAP.

I'm asking again: does this change actually break anything? It was just meant to show an evaluation warning about future removal. If it doesn't break anything then I don't understand the haste, if it does then I'll happily merge this myself at least for the stable branch.

> Let me add that being a maintainer for this package does not give you ownership of it or anything like that

Being a maintainer actually grants [some soft privileges](https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer) with regard to package direction. In particular:

> In case of conflict, the maintainer takes priority and is allowed to revert the changes.
