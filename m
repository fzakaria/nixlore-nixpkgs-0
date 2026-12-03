From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 2.5.6 -> 2.5.7
Date: Thu, 03 Dec 2026 10:31:53 +0000
Message-ID: <596354.c7375372600@nixpkgs.nixlore.dev>
In-Reply-To: <596354@nixpkgs.nixlore.dev>
References: <596354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596354#issuecomment-7375372600
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596354-to-release-26.05 origin/release-26.05
cd .worktree/backport-596354-to-release-26.05
git switch --create backport-596354-to-release-26.05
git cherry-pick -x ceb3580da5e24eef0357f8bb7f63d4be95cbebae
```
