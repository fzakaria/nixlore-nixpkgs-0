From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whichllm: 0.5.7 -> 0.5.9
Date: Thu, 11 Jun 2026 13:52:32 +0000
Message-ID: <530607.c4681291855@nixpkgs.nixlore.dev>
In-Reply-To: <530607@nixpkgs.nixlore.dev>
References: <530607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530607#issuecomment-4681291855
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530607-to-release-26.05 origin/release-26.05
cd .worktree/backport-530607-to-release-26.05
git switch --create backport-530607-to-release-26.05
git cherry-pick -x b4e664f0923ec6f40ab993981f52c8c5d096f01d
```
