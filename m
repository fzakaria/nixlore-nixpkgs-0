From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 3.29.0 -> 3.31.0
Date: Sun, 15 Nov 2026 20:14:49 +0000
Message-ID: <588153.c6900638416@nixpkgs.nixlore.dev>
In-Reply-To: <588153@nixpkgs.nixlore.dev>
References: <588153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588153#issuecomment-6900638416
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-588153-to-release-26.05 origin/release-26.05
cd .worktree/backport-588153-to-release-26.05
git switch --create backport-588153-to-release-26.05
git cherry-pick -x b994476e6b07e06d05d1a0e3acb18c02cbb2cad3 67da30c6dce01fd9bb24014d40298b958c2b063d
```
