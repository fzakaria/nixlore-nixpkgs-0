From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store-frontend: 2.15.86 -> 2.15.87
Date: Tue, 13 Jan 2026 21:04:01 +0000
Message-ID: <477658.c3746569933@nixpkgs.nixlore.dev>
In-Reply-To: <477658@nixpkgs.nixlore.dev>
References: <477658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477658#issuecomment-3746569933
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477658-to-release-25.11 origin/release-25.11
cd .worktree/backport-477658-to-release-25.11
git switch --create backport-477658-to-release-25.11
git cherry-pick -x 98b6e67b57e145f47ff496bc26a737887ec9a143
```
