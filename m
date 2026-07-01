From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rusty-v8: generalize and adopt it for all packages requiring rusty-v8 where feasible
Date: Wed, 01 Jul 2026 08:39:00 +0000
Message-ID: <533935.r4607189361@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935#pullrequestreview-4607189361
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since rusty-v8 builds aren't cheap I think I've mentioned before but I'm not a fan of this unless we track how many separate versions we're building & have a policy around how many versions back people can go.

I had a look around hydra to see if I could get the build times for rusty-v8 under deno but since it's not a top level package I couldn't manage to pull that info.

Also re: ai contribution guide:

> In the case of LLM‐based AI tooling used for commits, this **must** be in the form of an `Assisted-by:` Git commit trailer, including at least the tool name and the primary model name and version used for the contribution.

You'll need to amend your commits to have the tool name please
