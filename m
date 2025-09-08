From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2025.2 -> 2025.3
Date: Mon, 08 Sep 2025 10:23:41 +0000
Message-ID: <441157.c3265627628@nixpkgs.nixlore.dev>
In-Reply-To: <441157@nixpkgs.nixlore.dev>
References: <441157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441157#issuecomment-3265627628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441157-to-release-25.05 origin/release-25.05
cd .worktree/backport-441157-to-release-25.05
git switch --create backport-441157-to-release-25.05
git cherry-pick -x 728a45f0f7c0206e9dae1802c04b87c59dbb6253
```
