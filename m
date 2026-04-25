From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 25 Apr 2026 13:59:35 +0000
Message-ID: <513224.r4175622695@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#pullrequestreview-4175622695
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm still not convinced this should be part of the bot's criteria.

I see two separate concerns:

1. Is the bots criteria met
2. Are rulesets satisfied

The bot criteria relates to "this user is the maintainer of the package, the PR only affects their package, the package in question is safe to trust for non-committer PRs". This is firmly within the Nixpkgs domain.

Rulesets are about approvals and status checks. This is firmly within the GitHub domain.

If we do this, we must treat it as a workaround and a leaky abstraction. We must consider whether the downsides\* are worth the upsides.

\* leaky abstraction, increased complexity, etc.
