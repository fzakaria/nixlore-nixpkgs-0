From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.54 -> 2.11.55
Date: Tue, 30 Sep 2025 22:54:45 +0000
Message-ID: <447506.c3354044675@nixpkgs.nixlore.dev>
In-Reply-To: <447506@nixpkgs.nixlore.dev>
References: <447506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447506#issuecomment-3354044675
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447506-to-release-25.05 origin/release-25.05
cd .worktree/backport-447506-to-release-25.05
git switch --create backport-447506-to-release-25.05
git cherry-pick -x 492417d477c344fef841e6fddf0ba4f1e227c35a
```
