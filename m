From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: 1.33.2 -> 1.33.3
Date: Thu, 24 Jul 2025 06:40:01 +0000
Message-ID: <426829.c3112234152@nixpkgs.nixlore.dev>
In-Reply-To: <426829@nixpkgs.nixlore.dev>
References: <426829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426829#issuecomment-3112234152
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426829-to-release-25.05 origin/release-25.05
cd .worktree/backport-426829-to-release-25.05
git switch --create backport-426829-to-release-25.05
git cherry-pick -x 00055d5896e4cad9768d0c0b9cc4d5d4a8ec1f5b
```
