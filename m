From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: update to electron v43
Date: Sun, 23 Aug 2026 05:15:21 +0000
Message-ID: <555467.c5384371574@nixpkgs.nixlore.dev>
In-Reply-To: <555467@nixpkgs.nixlore.dev>
References: <555467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555467#issuecomment-5384371574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555467-to-release-26.05 origin/release-26.05
cd .worktree/backport-555467-to-release-26.05
git switch --create backport-555467-to-release-26.05
git cherry-pick -x 38f95b37816a896496a7fceab85a48d5b7081f68
```
