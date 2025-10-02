From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Thu, 02 Oct 2025 12:30:21 +0000
Message-ID: <447514.c3360992816@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3360992816
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem of a hash is that it's one-way. That means I have no simple way of taking the hash, and looking at the code files I touched - I will only find the name of the team in team-list.nix in there.

Hm, not sure what this means. I was talking about having both the GitHub team and the `team-list.nix` entry name be the same, semi-arbitrary string of characters. This way you can transparently search for what the people on that team are doing, etc.

> Also, putting these hash-teams in OWNERS, would be really annoying - because all context is missing.

I also can't see the problem here. Just as it would be fine for a contributor to have a completely unmemorable and arbitrary github handle, it should be fine for the team to do so as well.

> I'm pretty opposed to making any of this be related to "sponsoring or not". I don't want Nixpkgs-the-code to even appear as driven by that.

I can see that point too, yeah. I withdraw that particular suggestion. Maybe the following then:

1. Anyone can make a github team with an "opaque" name (we can set a standard for what "opaque" means). Note that this is already the case, all NixOS org members can make new teams with whatever name they want;
2. Naming teams after existing entities of any kind (non-profits, corporations, etc) requires explicit and separate SC approval.
