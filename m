From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: update to electron v43
Date: Mon, 24 Aug 2026 21:42:12 +0000
Message-ID: <555557.c5401748510@nixpkgs.nixlore.dev>
In-Reply-To: <555557@nixpkgs.nixlore.dev>
References: <555557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555557#issuecomment-5401748510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555557-to-release-26.05 origin/release-26.05
cd .worktree/backport-555557-to-release-26.05
git switch --create backport-555557-to-release-26.05
git cherry-pick -x e217186189f4f312e341366cc65f50cdd9f7aade
```
