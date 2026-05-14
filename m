From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.4.0 -> 26.5.2
Date: Thu, 14 May 2026 14:40:17 +0000
Message-ID: <519756.c4451693194@nixpkgs.nixlore.dev>
In-Reply-To: <519756@nixpkgs.nixlore.dev>
References: <519756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519756#issuecomment-4451693194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519756-to-release-25.11 origin/release-25.11
cd .worktree/backport-519756-to-release-25.11
git switch --create backport-519756-to-release-25.11
git cherry-pick -x 625fd050f204040ca0f74487f5fa7049f0b4c385
```
