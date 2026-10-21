From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs: Remove maintainer callouts for implementation from user facing docs
Date: Wed, 21 Oct 2026 19:55:38 +0000
Message-ID: <576904.c6325198069@nixpkgs.nixlore.dev>
In-Reply-To: <576904@nixpkgs.nixlore.dev>
References: <576904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576904#issuecomment-6325198069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * haskell.section.md 15 TODO markers are they resolved? Please create issues and delete them from the user facing docs. cc [@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell)  could you clean the haskell docs from these kind of things?

I don't quite see... *why*? These are code comments, right? They are not visible to readers - so where exactly is the problem? We have tons of code comments in nix-code, why is documentation-code different?

If the problem is, that these comments make it into the rendered HTML as html comments, then I'd say the renderer should be adjusted to not do that. Supporting code comments in documentation is valuable.

I think the haskell case is very different to all the other examples you listed, because it's not user-facing.

> arguably a historical mistake

This is not about a mistake in Nix/Nixpkgs btw. It refers to the "target platform" as a concept, "arguably a historical mistake in the history of computing". So I don't think it belongs in the list of "maintainer callouts".
