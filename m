From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 02 Oct 2026 15:53:14 +0000
Message-ID: <564606.c5956094185@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5956094185
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564606-to-release-26.05 origin/release-26.05
cd .worktree/backport-564606-to-release-26.05
git switch --create backport-564606-to-release-26.05
git cherry-pick -x 5a3353b59a2dc253b0d2d15bb4468ecddbf906c9 45c1d8746c2533fda75f6a739988e4338c6bb971 14f433c5825b2e54d552b1619d1a80a2a6904d74
```
