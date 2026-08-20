From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: set target framework to net10.0
Date: Thu, 20 Aug 2026 19:30:26 +0000
Message-ID: <554019.c5360708911@nixpkgs.nixlore.dev>
In-Reply-To: <554019@nixpkgs.nixlore.dev>
References: <554019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554019#issuecomment-5360708911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554019-to-release-26.05 origin/release-26.05
cd .worktree/backport-554019-to-release-26.05
git switch --create backport-554019-to-release-26.05
git cherry-pick -x 94bbaa0888e871fa1f1ca387e759a115a88a3681
```
