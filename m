From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 30.1 -> 30.2
Date: Fri, 15 Aug 2025 01:11:47 +0000
Message-ID: <433757.c3190334201@nixpkgs.nixlore.dev>
In-Reply-To: <433757@nixpkgs.nixlore.dev>
References: <433757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433757#issuecomment-3190334201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433757-to-release-25.05 origin/release-25.05
cd .worktree/backport-433757-to-release-25.05
git switch --create backport-433757-to-release-25.05
git cherry-pick -x 256102ec3d621b2e08627038fea6c23d6ccf3622
```
