From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 12:06:59 +0000
Message-ID: <438368.c3239221584@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239221584
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We ping a certain number of maintainers for _review_, according to score.
> * Optional: We additionally ping _all relevant maintainers_ after the PR has been merged. Not for review, but to let them know that "package X has been removed".

This seems a reasonable starting point.

I suspect it may be useful to do the _additional_ ping earlier (still not for review) to give maintainers chance to veto and/or prepare a solution in their package before the PR is merged. 

However, I think we should see how it plays out in practice before making this notification earlier than the proposed "post-merge".

In that spirit, we should probably see how well the system identifies and scores maintainers in practice before we implement "ping all" at all, in any capacity. We wouldn't want to start pining every package maintainer in nixpkgs due to a flawed initial implementation 😂
