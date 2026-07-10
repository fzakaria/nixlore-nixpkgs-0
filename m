From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxp: 1.73.0 -> 1.74.0
Date: Fri, 10 Jul 2026 17:41:15 +0000
Message-ID: <539041.c4937973571@nixpkgs.nixlore.dev>
In-Reply-To: <539041@nixpkgs.nixlore.dev>
References: <539041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539041#issuecomment-4937973571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539041-to-release-26.05 origin/release-26.05
cd .worktree/backport-539041-to-release-26.05
git switch --create backport-539041-to-release-26.05
git cherry-pick -x 0cd698e2bd5fb0eab376a27dd78505e40f38f91e d9e26e209f69409538e1b2480a242dea89ccc768
```
