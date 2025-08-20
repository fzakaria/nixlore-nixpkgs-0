From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 4.1.3 -> 4.1.4
Date: Wed, 20 Aug 2025 18:59:11 +0000
Message-ID: <435146.c3207667628@nixpkgs.nixlore.dev>
In-Reply-To: <435146@nixpkgs.nixlore.dev>
References: <435146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435146#issuecomment-3207667628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435146-to-release-25.05 origin/release-25.05
cd .worktree/backport-435146-to-release-25.05
git switch --create backport-435146-to-release-25.05
git cherry-pick -x 92ac3cdaa7875d624ab7a86b2805c446bace66b6
```
