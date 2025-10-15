From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waagent: 2.14.0.0 -> 2.14.0.1
Date: Wed, 15 Oct 2025 14:31:48 +0000
Message-ID: <430823.c3406760012@nixpkgs.nixlore.dev>
In-Reply-To: <430823@nixpkgs.nixlore.dev>
References: <430823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430823#issuecomment-3406760012
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430823-to-release-25.05 origin/release-25.05
cd .worktree/backport-430823-to-release-25.05
git switch --create backport-430823-to-release-25.05
git cherry-pick -x 508dd8afbe75e97da249bc8a2840ff8b19fe45d8
```
