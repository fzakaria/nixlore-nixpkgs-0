From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 12:14:52 +0000
Message-ID: <447514.c3360917841@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360917841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should treat this as a separate issue to deal with. I don't think the hash stuff is going to work nicely, because that will be what shows up in review requests, too.
> 
> I think that's fine? The team is just an instrument to help a group of people deal with the workload better. It can be a completely arbitrary group of people, not necessarily related to a company, and so from my perspective it is ok to give the team an arbitrary name. I can see that the hash might be confusing to people at first, but once again it can be resolved with proper documentation (i.e. an announcement and team descriptions).

The problem of a hash is that it's one-way. That means I have no simple way of taking the hash, and looking at the code files I touched - I will only find the *name* of the team in team-list.nix in there.

Also, putting these hash-teams in OWNERS, would be really annoying - because all context is missing.

> After all, individual contributors are not required to have a descriptive handle of any kind, you can make your username by base64-ing `/dev/random`. I can't see why not let teams do the same.

That's something different, because the connection mentioned above is still kept. It still wouldn't be better for OWNERS, though.

Yes, maintainers can (and do!) have the same problem where github handle and maintainer entry are different. There have been asks to force them to be the same as well. So this is not something to *encourage*, imho.

> Ultimately it can be handled by either the Nixpkgs core team or the SC on a case-by-case basis, just as we do with sponsoring and discourse job posts already. Maybe we could have a mixed system, where the already-approved and paying sponsors get a team with their company name, and anyone else can make an opaquely-named team with arbitrary members.

I'm pretty opposed to making any of this be related to "sponsoring or not". I don't want Nixpkgs-the-code to even appear as driven by that.
