From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.29.1 -> 0.29.2
Date: Tue, 13 Oct 2026 10:17:06 +0000
Message-ID: <573392.c6143352277@nixpkgs.nixlore.dev>
In-Reply-To: <573392@nixpkgs.nixlore.dev>
References: <573392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573392#issuecomment-6143352277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573392-to-release-26.05 origin/release-26.05
cd .worktree/backport-573392-to-release-26.05
git switch --create backport-573392-to-release-26.05
git cherry-pick -x 13d28fee7ce3dfd1f97d684deb70302750d6a8c2
```
