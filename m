From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shipwright: 9.0.2 -> 9.0.5
Date: Thu, 14 Aug 2025 13:42:23 +0000
Message-ID: <427395.c3188507066@nixpkgs.nixlore.dev>
In-Reply-To: <427395@nixpkgs.nixlore.dev>
References: <427395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427395#issuecomment-3188507066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427395-to-release-25.05 origin/release-25.05
cd .worktree/backport-427395-to-release-25.05
git switch --create backport-427395-to-release-25.05
git cherry-pick -x 6ab6e596a89268fc2eb5a41142d363413b222478 714b21048b70c74d53bd0cd84771dec21b0b68bb
```
