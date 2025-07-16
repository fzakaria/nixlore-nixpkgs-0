From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pds: 0.4.107 -> 0.4.158
Date: Wed, 16 Jul 2025 09:42:08 +0000
Message-ID: <425593.c3077784477@nixpkgs.nixlore.dev>
In-Reply-To: <425593@nixpkgs.nixlore.dev>
References: <425593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425593#issuecomment-3077784477
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425593-to-release-25.05 origin/release-25.05
cd .worktree/backport-425593-to-release-25.05
git switch --create backport-425593-to-release-25.05
git cherry-pick -x 74c6279d5b8040f5c05adae12483e1d3666c8777
```
