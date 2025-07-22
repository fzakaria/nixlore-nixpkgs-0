From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 21:07:35 +0000
Message-ID: <427460.c3104835692@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#issuecomment-3104835692
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To avoid too much work for you in case of conflict(s), I think the commit where you reformat everything should be the last of the list, so that you can easily drop it and recreate it in case of conflict(s).

This isn't _hard_ to do with `git rebase -i`:

You can just replace the line that would otherwise pick the commit with a `b` (for break).

If you have the commit hash on your clipboard, you can also reuse or reedit its commit message via `-c` or `-C`.

But yes, not needing to do an interactive rebase is slightly simpler.
