From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.10.1 -> 3.10.2
Date: Sun, 28 Sep 2025 07:53:58 +0000
Message-ID: <445710.c3342502335@nixpkgs.nixlore.dev>
In-Reply-To: <445710@nixpkgs.nixlore.dev>
References: <445710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445710#issuecomment-3342502335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445710-to-release-25.05 origin/release-25.05
cd .worktree/backport-445710-to-release-25.05
git switch --create backport-445710-to-release-25.05
git cherry-pick -x 87f49aed8075e600a7e2b0cdbdd10b52d4608907
```
