From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_3: 2.3.3 -> 2.3.4
Date: Sat, 30 Aug 2025 11:58:00 +0000
Message-ID: <436930.c3239216126@nixpkgs.nixlore.dev>
In-Reply-To: <436930@nixpkgs.nixlore.dev>
References: <436930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436930#issuecomment-3239216126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-436930-to-release-25.05 origin/release-25.05
cd .worktree/backport-436930-to-release-25.05
git switch --create backport-436930-to-release-25.05
git cherry-pick -x 7b7f93af755f48c0ab47411a33d97a26a92ef0af
```
