From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ci/github-script/bot: skip mergeability checks temporarily
Date: Mon, 15 Dec 2025 19:51:12 +0000
Message-ID: <471089.c3657333301@nixpkgs.nixlore.dev>
In-Reply-To: <471089@nixpkgs.nixlore.dev>
References: <471089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471089#issuecomment-3657333301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471089-to-release-25.11 origin/release-25.11
cd .worktree/backport-471089-to-release-25.11
git switch --create backport-471089-to-release-25.11
git cherry-pick -x e07088a305234ba7fa61345fa680da70c26a889c
```
