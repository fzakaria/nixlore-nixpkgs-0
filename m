From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 15:42:02 +0000
Message-ID: <442387.c3398048071@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3398048071
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll let the author say more, but as reviewer, I read through the linked PR and saw a group a people trying to unify a pattern using a function they concocted. It all looked really low stakes.

- https://github.com/NixOS/nixpkgs/pull/413036

So the grounds I accepted it on were:

- [x] Unification of disparate patterns
- [x] Generally shorter
- [x] Ability to integrate an eager new collaborator into Nixpkgs with a low-stakes PR

The final one was why I'm both so ruffled above and the _main_ reason I said yes.
