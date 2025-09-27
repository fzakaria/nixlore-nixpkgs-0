From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:23:47 +0000
Message-ID: <438559.r3274973839@nixpkgs.nixlore.dev>
In-Reply-To: <438559@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#pullrequestreview-3274973839
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

2 nits with the comments in `ci/default.nix`, and some confusion about the redundant-parentheses rule not applying to all redundant parentheses. 

Also, I don't think we fully resolved the [conversation](https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2313535193) regarding clarifying parens around `or` expressions?

But no blockers, so LGTM.

Thanks for pushing to get this added; this kinda linting should help to improve the baseline code quality, or at least cleanliness.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
