From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: 3.55.0 -> 3.57.0
Date: Sat, 07 Feb 2026 16:01:08 +0000
Message-ID: <487518.c3864747821@nixpkgs.nixlore.dev>
In-Reply-To: <487518@nixpkgs.nixlore.dev>
References: <487518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487518#issuecomment-3864747821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487518-to-release-25.11 origin/release-25.11
cd .worktree/backport-487518-to-release-25.11
git switch --create backport-487518-to-release-25.11
git cherry-pick -x 18e88d07b06b245df54816de825a5f241ed75960
```
