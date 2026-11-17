From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 4.5.1 -> 4.5.2
Date: Tue, 17 Nov 2026 21:49:46 +0000
Message-ID: <589537.c6961987024@nixpkgs.nixlore.dev>
In-Reply-To: <589537@nixpkgs.nixlore.dev>
References: <589537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589537#issuecomment-6961987024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-589537-to-release-26.05 origin/release-26.05
cd .worktree/backport-589537-to-release-26.05
git switch --create backport-589537-to-release-26.05
git cherry-pick -x 8bdde61e5faa81a46a7ddf1f134999c40d037717
```
