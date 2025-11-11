From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.30.2 -> 0.3.31.7
Date: Tue, 11 Nov 2025 05:42:15 +0000
Message-ID: <459993.c3515086541@nixpkgs.nixlore.dev>
In-Reply-To: <459993@nixpkgs.nixlore.dev>
References: <459993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459993#issuecomment-3515086541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459993-to-release-25.05 origin/release-25.05
cd .worktree/backport-459993-to-release-25.05
git switch --create backport-459993-to-release-25.05
git cherry-pick -x 6b659f0f352341e327089437bb1a0cf4a9815ffe
```
