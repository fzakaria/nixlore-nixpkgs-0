From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: 0.7.0 -> 0.8.0
Date: Tue, 19 Aug 2025 07:58:39 +0000
Message-ID: <427178.c3199669184@nixpkgs.nixlore.dev>
In-Reply-To: <427178@nixpkgs.nixlore.dev>
References: <427178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427178#issuecomment-3199669184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427178-to-release-25.05 origin/release-25.05
cd .worktree/backport-427178-to-release-25.05
git switch --create backport-427178-to-release-25.05
git cherry-pick -x 1b01144f0475718dd0377b2d8c7ddc7482d84d24
```
