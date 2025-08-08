From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.20.4 -> 0.3.22.1
Date: Fri, 08 Aug 2025 19:30:48 +0000
Message-ID: <431298.c3169087953@nixpkgs.nixlore.dev>
In-Reply-To: <431298@nixpkgs.nixlore.dev>
References: <431298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431298#issuecomment-3169087953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431298-to-release-25.05 origin/release-25.05
cd .worktree/backport-431298-to-release-25.05
git switch --create backport-431298-to-release-25.05
git cherry-pick -x 6e8a9912bf31f90b6eaf068e73e564221ef20fa2
```
