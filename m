From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Tue, 30 Sep 2025 16:28:02 +0000
Message-ID: <447514.c3352958093@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352958093
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While there's some tricky implementation details, we don't expect this overall idea to be controversial, so we'll go ahead without any formal approval

While I'm not saying the idea is bad, I would still consider it controversial enough that we should discuss it first.

My reason being:

We are currently treating the maintainers file as source of truth. We are now moving to a system where we split the source of truth between two systems.

Shouldn't we instead do the same thing that we do for maintainers for teams as well? Aka sync the team-list to GitHub memberships?

That's what RFC 39 did and still does.
