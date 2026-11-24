From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.19.2 -> 2.19.3
Date: Tue, 24 Nov 2026 15:23:45 +0000
Message-ID: <588893.c7135952296@nixpkgs.nixlore.dev>
In-Reply-To: <588893@nixpkgs.nixlore.dev>
References: <588893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588893#issuecomment-7135952296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-588893-to-release-26.05 origin/release-26.05
cd .worktree/backport-588893-to-release-26.05
git switch --create backport-588893-to-release-26.05
git cherry-pick -x c404c0f7f4ee0c81507504b48f25a7c44e68ca72
```
