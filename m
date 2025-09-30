From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.19.0 -> 22.20.0
Date: Tue, 30 Sep 2025 15:32:20 +0000
Message-ID: <445791.c3352766170@nixpkgs.nixlore.dev>
In-Reply-To: <445791@nixpkgs.nixlore.dev>
References: <445791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445791#issuecomment-3352766170
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-445791-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-445791-to-staging-25.05
git switch --create backport-445791-to-staging-25.05
git cherry-pick -x b7b1ce197f43b6b916ac8e8cc4b2cc736a5e8f05
```
