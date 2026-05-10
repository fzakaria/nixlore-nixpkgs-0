From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.09.2 -> 25.09.3
Date: Sun, 10 May 2026 15:33:06 +0000
Message-ID: <517686.c4415660242@nixpkgs.nixlore.dev>
In-Reply-To: <517686@nixpkgs.nixlore.dev>
References: <517686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517686#issuecomment-4415660242
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-517686-to-release-25.11 origin/release-25.11
cd .worktree/backport-517686-to-release-25.11
git switch --create backport-517686-to-release-25.11
git cherry-pick -x 210811905c766ca7b1434da28d8b0be548edfbce
```
