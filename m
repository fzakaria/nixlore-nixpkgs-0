From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryzenadj: 0.17.0 -> 0.19.0
Date: Tue, 02 Jun 2026 16:03:15 +0000
Message-ID: <527120.c4604275675@nixpkgs.nixlore.dev>
In-Reply-To: <527120@nixpkgs.nixlore.dev>
References: <527120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527120#issuecomment-4604275675
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527120-to-release-25.11 origin/release-25.11
cd .worktree/backport-527120-to-release-25.11
git switch --create backport-527120-to-release-25.11
git cherry-pick -x 1ca91f43b10f883bd826c40ba009ff50b61b0fdd
```
