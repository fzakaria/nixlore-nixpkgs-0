From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.12.22 -> 1.12.23
Date: Tue, 14 Jul 2026 16:33:44 +0000
Message-ID: <541804.c4971595542@nixpkgs.nixlore.dev>
In-Reply-To: <541804@nixpkgs.nixlore.dev>
References: <541804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541804#issuecomment-4971595542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541804-to-release-26.05 origin/release-26.05
cd .worktree/backport-541804-to-release-26.05
git switch --create backport-541804-to-release-26.05
git cherry-pick -x 105d54a0469e0c9eedf87f845acc21479d74a19f
```
