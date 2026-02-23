From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet: 1.40.1 -> 1.41.2
Date: Mon, 23 Feb 2026 13:47:01 +0000
Message-ID: <492068.c3944882863@nixpkgs.nixlore.dev>
In-Reply-To: <492068@nixpkgs.nixlore.dev>
References: <492068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492068#issuecomment-3944882863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492068-to-release-25.11 origin/release-25.11
cd .worktree/backport-492068-to-release-25.11
git switch --create backport-492068-to-release-25.11
git cherry-pick -x b22917fa0516f3728485639dd41da2eda2ed3ac9
```
