From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2026.1 -> 2026.2
Date: Sun, 26 Apr 2026 13:55:34 +0000
Message-ID: <513207.c4322182619@nixpkgs.nixlore.dev>
In-Reply-To: <513207@nixpkgs.nixlore.dev>
References: <513207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513207#issuecomment-4322182619
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-513207-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-513207-to-staging-25.11
git switch --create backport-513207-to-staging-25.11
git cherry-pick -x b68a43f8645dc95fd2b4a18e02d3ae9650c546be
```
