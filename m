From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.6.19 -> 2.6.20
Date: Thu, 19 Mar 2026 05:05:01 +0000
Message-ID: <501208.c4087834744@nixpkgs.nixlore.dev>
In-Reply-To: <501208@nixpkgs.nixlore.dev>
References: <501208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501208#issuecomment-4087834744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501208-to-release-25.11 origin/release-25.11
cd .worktree/backport-501208-to-release-25.11
git switch --create backport-501208-to-release-25.11
git cherry-pick -x 15f0c9232483a06184ebc3fd09861537d1c2d964
```
