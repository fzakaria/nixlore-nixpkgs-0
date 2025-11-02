From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add trusted maintainers
Date: Sun, 02 Nov 2025 11:36:19 +0000
Message-ID: <457770.c3477888715@nixpkgs.nixlore.dev>
In-Reply-To: <457770@nixpkgs.nixlore.dev>
References: <457770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457770#issuecomment-3477888715
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More elaborated checks for rebuild counts were intentionally left out, because it is already the case that regular maintainers can merge potentially breaking updates to load-bearing packages. To help all maintainers deal with the fallout of such a merge, the merge-bot should be extended to support merging reverts instead. This is out of scope for here, though.

Allowing the merge bot to merge reverts is a good idea, and definitely helps with this issue. However, I'm still in favour of adding a rebuild limit to the merge bot.

The premise of the merge bot is that maintainers can be trusted to maintain their own package; when a PR indirectly affects many other packages, that may require the attention of someone with additional trust (i.e. a committer, or perhaps a trusted maintainer). I think we can codify that as a rebuild limit.

I agree both of these ideas are out of scope.
