From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.8.4 -> 2.8.5
Date: Tue, 22 Sep 2026 14:45:45 +0000
Message-ID: <565868.c5778594707@nixpkgs.nixlore.dev>
In-Reply-To: <565868@nixpkgs.nixlore.dev>
References: <565868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565868#issuecomment-5778594707
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-565868-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-565868-to-staging-26.05
git switch --create backport-565868-to-staging-26.05
git cherry-pick -x b2e5a7c32ef5cfda49a88303612c10e8babcbf74
```
