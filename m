From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Thu, 22 Jan 2026 23:08:32 +0000
Message-ID: <481205.c3787218504@nixpkgs.nixlore.dev>
In-Reply-To: <481205@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205#issuecomment-3787218504
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the comments for mass rebuild checks and commit checks should be entirely separate, so that they don't overwrite each other.

Agreed, I'll work on this.

> I also noticed that labels won't be set for PRs which have the mass-rebuild-review-comment. This is unfortunate.

They should be?? I'll look into it.
