From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] {workflows/lint,ci/github-script}: lint commit messages
Date: Thu, 18 Dec 2025 14:00:23 +0000
Message-ID: <472009.c3670423206@nixpkgs.nixlore.dev>
In-Reply-To: <472009@nixpkgs.nixlore.dev>
References: <472009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472009#issuecomment-3670423206
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472009-to-release-25.11 origin/release-25.11
cd .worktree/backport-472009-to-release-25.11
git switch --create backport-472009-to-release-25.11
git cherry-pick -x fde57d8b9933362edb2417ccbcbe331c9118ee0e
```
