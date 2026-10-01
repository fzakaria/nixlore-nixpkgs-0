From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Thu, 01 Oct 2026 19:31:44 +0000
Message-ID: <539500.c5939024751@nixpkgs.nixlore.dev>
In-Reply-To: <539500@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-5939024751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539500-to-release-26.05 origin/release-26.05
cd .worktree/backport-539500-to-release-26.05
git switch --create backport-539500-to-release-26.05
git cherry-pick -x 13305f9bdbda2907323730c176e8eefc20d11cc2 25c49190ff919747a74e2e58f15c4e6978f65717 eb400286d808797eefb1e006faef9c868e560be9 b9cf8c8170faf9da1b091aa3393d9adcb82dd16b e59c5479c0f6b50f7316449fdd60ea5b9a2e2c35 7246360b7d587d439df8d42d6847488f076e161e 2c2686cbbed0efd15f0b1c3f657da865bb0ba0ad
```
