From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ci/github-script/reviewers: revoke stale review requests
Date: Mon, 18 May 2026 03:07:05 +0000
Message-ID: <521360.c4473887278@nixpkgs.nixlore.dev>
In-Reply-To: <521360@nixpkgs.nixlore.dev>
References: <521360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521360#issuecomment-4473887278
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I forgot about https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/backport.yml#L55. Still fine to merge, I'll just request a new GitHub app for backports.

@mdaniels5757, we could instead write a shield for this so it doesn't remove the PR author from a backport of their own PR. We can look this up via the head ref, which the backport flow always contains the PR number in, then get the author from there and exclude them from the list of reviews to revoke. 

Would this work? This would also remove the need for another GitHub app. Want me to draft this? Or do you think a separate app identity is cleaner? I'm fine with that too.
