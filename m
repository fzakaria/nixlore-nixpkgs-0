From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.turtle: fix mv not working on dirs
Date: Sun, 28 Sep 2025 23:21:28 +0000
Message-ID: <446337.c3344391854@nixpkgs.nixlore.dev>
In-Reply-To: <446337@nixpkgs.nixlore.dev>
References: <446337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446337#issuecomment-3344391854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446337-to-release-25.05 origin/release-25.05
cd .worktree/backport-446337-to-release-25.05
git switch --create backport-446337-to-release-25.05
git cherry-pick -x 9666a0de1b471db03519d4d59d14bf9321a3ff89
```
