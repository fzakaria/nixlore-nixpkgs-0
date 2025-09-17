From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: use electron_36
Date: Wed, 17 Sep 2025 15:54:07 +0000
Message-ID: <442657.c3303632550@nixpkgs.nixlore.dev>
In-Reply-To: <442657@nixpkgs.nixlore.dev>
References: <442657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442657#issuecomment-3303632550
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442657-to-release-25.05 origin/release-25.05
cd .worktree/backport-442657-to-release-25.05
git switch --create backport-442657-to-release-25.05
git cherry-pick -x 5f619c0c3ccbc17946cc117599d26c2e1b829588
```
