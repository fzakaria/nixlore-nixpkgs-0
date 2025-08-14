From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/commits: allow reason for not cherry-picking
Date: Thu, 14 Aug 2025 16:18:07 +0000
Message-ID: <433387.r3121218300@nixpkgs.nixlore.dev>
In-Reply-To: <433387@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387#pullrequestreview-3121218300
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine with this. My intuition is that it'll be used on a small fraction of backport / PRs to the release branch and the status quo ("oh yeah, that's fine, ignore the rules for this one") will continue. As a result, the value delivered here is low, in my estimation.

I do appreciate the trailer `No-Cherry-Pick`. Bikeshedding, it could be named `Not-cherry-picked-because` or `Release-only-commit-reason` or `Merge-rule-exception`. Note that most trailers have an initial capital and then all lowercase.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
