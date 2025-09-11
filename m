From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate kmymoney and alkima to by-name
Date: Thu, 11 Sep 2025 13:40:10 +0000
Message-ID: <439244.c3280766541@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244#issuecomment-3280766541
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that feedback given a lot of times, but is this really needed? Revert chance for this type of commits is very low and migrate to by-name implies some possible refactorings and modernizations along the way.

I do agree that the revert chances are low. For the latter, I don't really agree, and I think multiple reviewers of the author's PRs (e.g. in https://github.com/NixOS/nixpkgs/pull/433107#pullrequestreview-3148260691 or https://github.com/NixOS/nixpkgs/pull/435073#issuecomment-3204356811) share the same feeling.

> We may be too nitpicky here

I generally don't do it, and I dislike doing it. But for @guylamar2006, an active contributor who has all the potential to become a committer, I do prefer that they set higher standards for their commits...
