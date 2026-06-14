From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: init at 140.11.0esr-bb23
Date: Sun, 14 Jun 2026 19:17:05 +0000
Message-ID: <528210.c4702778866@nixpkgs.nixlore.dev>
In-Reply-To: <528210@nixpkgs.nixlore.dev>
References: <528210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528210#issuecomment-4702778866
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Closing this PR on the basis that there is no committer willing to maintain this as of yet, and betterbird is basically a web browser:
> 
> https://github.com/NixOS/nixpkgs/blob/7820e0a5deb14c5b7c5ef2e81afb0e42ff0f9d63/pkgs/README.md?plain=1#L61-L62


>   * Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates.
>    This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

1. That does not say "all browser-like software must be maintained by a committer". It says "security-critical fast-moving".
2. Even if we think that applies to this PR, which is worth discussing, the first reaction shouldn't be to close before even having the discussion.

If you really want to block a PR (pending discussion), it's usually best to use a blocking review ("request changes").

> Of course if any committer wants to maintain betterbird, they can reopen and merge.

I'm not personally interested in maintaining (though I am happy to be pinged on PRs that need attention, ad hoc). But I will re-open for now so that the PR isn't dismissed out of hand.


> See https://github.com/NixOS/nixpkgs/pull/475582 for similar discussion

That seems an entirely different discussion, that a) derailed and b) focused on whether the package should be un-marked as vulnerable.

I don't see how it can be used as a justification for closing this PR.
