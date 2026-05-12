From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.burner-redis: 0.1.6 -> 0.1.7
Date: Tue, 12 May 2026 02:02:57 +0000
Message-ID: <519204.c4426737349@nixpkgs.nixlore.dev>
In-Reply-To: <519204@nixpkgs.nixlore.dev>
References: <519204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519204#issuecomment-4426737349
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519204-to-release-25.11 origin/release-25.11
cd .worktree/backport-519204-to-release-25.11
git switch --create backport-519204-to-release-25.11
git cherry-pick -x 5b3e6b387d76876c643615c1de1fdbadd4917ef9
```
