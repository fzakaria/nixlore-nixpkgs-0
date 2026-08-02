From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.15 -> 3.0.16
Date: Sun, 02 Aug 2026 18:05:21 +0000
Message-ID: <539669.c5159656775@nixpkgs.nixlore.dev>
In-Reply-To: <539669@nixpkgs.nixlore.dev>
References: <539669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539669#issuecomment-5159656775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539669-to-release-26.05 origin/release-26.05
cd .worktree/backport-539669-to-release-26.05
git switch --create backport-539669-to-release-26.05
git cherry-pick -x 2356d4e708e3a4ad4cb3cd6bb196d2fef78af3d8
```
