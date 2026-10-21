From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: use the system CA store for postgres, doris and mongodb_metrics
Date: Wed, 21 Oct 2026 02:01:44 +0000
Message-ID: <576584.c6306161581@nixpkgs.nixlore.dev>
In-Reply-To: <576584@nixpkgs.nixlore.dev>
References: <576584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576584#issuecomment-6306161581
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576584-to-release-26.05 origin/release-26.05
cd .worktree/backport-576584-to-release-26.05
git switch --create backport-576584-to-release-26.05
git cherry-pick -x 711e2ef9e7b80cb29f293af90d9e0b8700b9fc5b
```
