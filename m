From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: 12.16.4 -> 12.17.0
Date: Mon, 24 Aug 2026 19:16:53 +0000
Message-ID: <555978.c5400113910@nixpkgs.nixlore.dev>
In-Reply-To: <555978@nixpkgs.nixlore.dev>
References: <555978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555978#issuecomment-5400113910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555978-to-release-26.05 origin/release-26.05
cd .worktree/backport-555978-to-release-26.05
git switch --create backport-555978-to-release-26.05
git cherry-pick -x c5720b68a128a227bc7fa7d96dc6171b587d24d5
```
