From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 20:41:22 +0000
Message-ID: <534657.c4985088461@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4985088461
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest problem that led to the policy effort was the increase in automated [extractive contributions](https://llvm.org/docs/AIToolPolicy.html#extractive-contributions).

Correct, and when someone sees an AGENTS.md in the repo, they think the project is more LLM-friendly, leading to more extractive contributions from people too lazy to read a couple paragraphs. The malicious AI users would create extractive PRs anyway, but now we're encouraging more of that from more polite AI users, _as if that is a valid kind of contribution to nixpkgs_.

There is practically zero barrier to contributing to nixpkgs, there's nothing to lower here. We don't block PRs from people who don't read the guidelines for their first contribution (nor should we), we simply point them to said guidelines and help them along. With this PR and the whole AI guideline faffery, we're just wasting reviewers' time on reviewing slop when reviewers don't even review complex human PRs anyway.
