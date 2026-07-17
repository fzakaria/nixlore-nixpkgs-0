From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label llm-assisted PRs accordingly
Date: Fri, 17 Jul 2026 22:44:43 +0000
Message-ID: <542798.c5008207442@nixpkgs.nixlore.dev>
In-Reply-To: <542798@nixpkgs.nixlore.dev>
References: <542798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542798#issuecomment-5008207442
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one suggestion i heard on this at bornhack from @SomeoneSerge is that, rather than simply using such a label to opt _not_ to review such assisted contributions, in the case of PRs touching more impactful internals, one might instead want to put _more_ scrutiny into ensuring the change ends up for the better.

Agree. 
LLMs make different classes of errors than humans do, so as a reviewer I would love to be clued in as early as possible. The commit message is typically one or two clicks away in the github UI, while the PR body checkbox does not indicate whether an LLM was actually involved or not.
