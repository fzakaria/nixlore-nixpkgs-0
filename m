From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix-tlspol: 1.8.25 -> 1.8.26
Date: Thu, 19 Feb 2026 21:19:38 +0000
Message-ID: <492219.c3930124393@nixpkgs.nixlore.dev>
In-Reply-To: <492219@nixpkgs.nixlore.dev>
References: <492219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492219#issuecomment-3930124393
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492219-to-release-25.11 origin/release-25.11
cd .worktree/backport-492219-to-release-25.11
git switch --create backport-492219-to-release-25.11
git cherry-pick -x 88aecfed3ee4a24ff56881cb15713f6a3d31da8c
```
