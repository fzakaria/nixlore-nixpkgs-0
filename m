From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.12.2 -> 6.13.2
Date: Wed, 10 Jun 2026 18:00:10 +0000
Message-ID: <529571.c4672967729@nixpkgs.nixlore.dev>
In-Reply-To: <529571@nixpkgs.nixlore.dev>
References: <529571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529571#issuecomment-4672967729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529571-to-release-25.11 origin/release-25.11
cd .worktree/backport-529571-to-release-25.11
git switch --create backport-529571-to-release-25.11
git cherry-pick -x 3d067b05b900eaebc9b4bcfda423938e0c435783
```
