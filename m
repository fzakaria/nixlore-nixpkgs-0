From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cewl: regenerate lockfile
Date: Mon, 01 Dec 2025 18:30:57 +0000
Message-ID: <463920.c3598220183@nixpkgs.nixlore.dev>
In-Reply-To: <463920@nixpkgs.nixlore.dev>
References: <463920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463920#issuecomment-3598220183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463920-to-release-25.05 origin/release-25.05
cd .worktree/backport-463920-to-release-25.05
git switch --create backport-463920-to-release-25.05
git cherry-pick -x 7968ed466d96899746cf4b2f45a43cace9a49b93
```
