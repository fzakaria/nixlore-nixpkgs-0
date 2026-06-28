From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Sun, 28 Jun 2026 20:37:39 +0000
Message-ID: <503256.c4827324270@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4827324270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503256-to-release-25.11 origin/release-25.11
cd .worktree/backport-503256-to-release-25.11
git switch --create backport-503256-to-release-25.11
git cherry-pick -x 8292d56c430f3a4724bd09cc9f52dbb7d06ad35f
```
