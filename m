From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slacky: 0.0.6 -> 0.0.7
Date: Fri, 21 Nov 2025 03:42:56 +0000
Message-ID: <463585.c3561217752@nixpkgs.nixlore.dev>
In-Reply-To: <463585@nixpkgs.nixlore.dev>
References: <463585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463585#issuecomment-3561217752
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463585-to-release-25.05 origin/release-25.05
cd .worktree/backport-463585-to-release-25.05
git switch --create backport-463585-to-release-25.05
git cherry-pick -x 6aabee670baa6f0e4797cc2ccd58f0b779e74433
```
