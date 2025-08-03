From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: use finalAttrs
Date: Sun, 03 Aug 2025 16:03:49 +0000
Message-ID: <430424.c3148515739@nixpkgs.nixlore.dev>
In-Reply-To: <430424@nixpkgs.nixlore.dev>
References: <430424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430424#issuecomment-3148515739
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430424-to-release-25.05 origin/release-25.05
cd .worktree/backport-430424-to-release-25.05
git switch --create backport-430424-to-release-25.05
git cherry-pick -x 2e130ff1a1eb91cca84564fccb680414616a417f
```
