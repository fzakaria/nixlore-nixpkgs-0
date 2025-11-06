From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add hint about stuck GitHub
Date: Thu, 06 Nov 2025 14:58:52 +0000
Message-ID: <459122.r3428644571@nixpkgs.nixlore.dev>
In-Reply-To: <459122@nixpkgs.nixlore.dev>
References: <459122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459122#pullrequestreview-3428644571
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We also have cases where maintainers can merge their own PRs - when a committer has approved them. In this case - they can't leave an approval, because that's not possible as the author.

I'm assuming many PR events will cause github to check "is this ready to merge now", not just "approval reviews".

I think the wording is fine as-is, but if we were to investigate exactly which events are effective here we could give a few alternative examples that authors can also use.

E.g. does a comment-only review also work?

I don't want to block this PR on that though, since it already covers most cases and hints to users that doing _something_ may help even in the cases it doesn't cover.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
