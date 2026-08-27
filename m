From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dusklight: fix aarch64 hash
Date: Thu, 27 Aug 2026 09:17:22 +0000
Message-ID: <556962.c5436945701@nixpkgs.nixlore.dev>
In-Reply-To: <556962@nixpkgs.nixlore.dev>
References: <556962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556962#issuecomment-5436945701
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556962-to-release-26.05 origin/release-26.05
cd .worktree/backport-556962-to-release-26.05
git switch --create backport-556962-to-release-26.05
git cherry-pick -x dccde518a45fda73284c3c4772b6556337975805
```
