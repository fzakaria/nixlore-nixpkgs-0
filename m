From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Thu, 15 Oct 2026 08:35:14 +0000
Message-ID: <562912.c6187970450@nixpkgs.nixlore.dev>
In-Reply-To: <562912@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#issuecomment-6187970450
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We might need a discussion whether this is the right approach.
> 
> Where can I find that discussion?

Nobody raised any objection, so we never had such a discussion.

> This comment is incredibly annoying to have posted every time. Comments like this should only be posted if there is an actual problem to be found, not in advance.

In principle, I agree. However, in practice I don't see how we can automatically lint documentation changes for the kinda things outlined in the styleguide.

If we had tooling that covered the majority or the most important things, then I'd gladly switch to a 'request changes after linting' approach instead.

In the meantime, I wonder if we can mitigate the noise by adding more exceptions like https://github.com/NixOS/nixpkgs/pull/572900? E.g., we could skip posting the reminder if the only docs changes are to release notes, or if the PR looks like a staging-sync, etc.

That said, I think "incredibly annoying" is overstating it a bit. It gets posted at most _once_ per PR, and can easily be ignored if you're already familiar with the styleguide.
