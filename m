From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 148.0.3967.54 -> 148.0.3967.70
Date: Tue, 19 May 2026 14:41:18 +0000
Message-ID: <521801.c4488886589@nixpkgs.nixlore.dev>
In-Reply-To: <521801@nixpkgs.nixlore.dev>
References: <521801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521801#issuecomment-4488886589
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521801-to-release-25.11 origin/release-25.11
cd .worktree/backport-521801-to-release-25.11
git switch --create backport-521801-to-release-25.11
git cherry-pick -x f433e1ceeab47d682c38d87a38bc41517e76f8ad
```
