From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: 26.1.2 -> 26.2.2
Date: Wed, 28 Oct 2026 23:37:42 +0000
Message-ID: <580134.c6483569200@nixpkgs.nixlore.dev>
In-Reply-To: <580134@nixpkgs.nixlore.dev>
References: <580134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580134#issuecomment-6483569200
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-580134-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-580134-to-staging-26.05
git switch --create backport-580134-to-staging-26.05
git cherry-pick -x 4d188fa12c4a31deaa3cd0c5a8ddc6c6a26e96b2
```
