From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Wed, 21 Jan 2026 10:57:15 +0000
Message-ID: <462319.c3777461802@nixpkgs.nixlore.dev>
In-Reply-To: <462319@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#issuecomment-3777461802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, but you are reviewing the individual commits, not just the PR diff?

Correct.

> I'm not sure what the convention is here

This is under debate:

- https://github.com/NixOS/nixpkgs/pull/400934

And I should admit that I'm reviewing according to my own conventions which are a pretty similar to what's suggested there :).

> but I've been assuming that only the final state is important (e.g. if someone doesn't like something about my PR, it is sufficient to add a new commit addressing their comment, rather than rewriting old commits to do so)

I think that there is value to multiple commits in a PR, because often some commits are justified no matter what are the other commits. However sometimes the latter commits are the main goal of the PR.

In this PR, the separation makes sense too because your are fixing multiple issues that are related. I just think that when doing that there's value in minimizing diff noise such as noted above.
