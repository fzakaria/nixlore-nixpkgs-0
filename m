From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.14.4 -> 4.14.5
Date: Mon, 12 Oct 2026 07:08:57 +0000
Message-ID: <570818.c6119474689@nixpkgs.nixlore.dev>
In-Reply-To: <570818@nixpkgs.nixlore.dev>
References: <570818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570818#issuecomment-6119474689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570818-to-release-26.05 origin/release-26.05
cd .worktree/backport-570818-to-release-26.05
git switch --create backport-570818-to-release-26.05
git cherry-pick -x 9c9172dc824ca5f3dd6c6fefa66c7c18341927ed
```
