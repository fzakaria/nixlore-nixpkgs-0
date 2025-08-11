From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 293.250630.0 -> 299.250725.1
Date: Mon, 11 Aug 2025 12:09:43 +0000
Message-ID: <425682.c3174495761@nixpkgs.nixlore.dev>
In-Reply-To: <425682@nixpkgs.nixlore.dev>
References: <425682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425682#issuecomment-3174495761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425682-to-release-25.05 origin/release-25.05
cd .worktree/backport-425682-to-release-25.05
git switch --create backport-425682-to-release-25.05
git cherry-pick -x 5ba3f27dcea52d6ab9fe4710fa22fd1365272111
```
