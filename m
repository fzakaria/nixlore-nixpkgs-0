From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontainer: 1.6.1 -> 1.6.2
Date: Sat, 29 Aug 2026 08:56:17 +0000
Message-ID: <556597.c5461416435@nixpkgs.nixlore.dev>
In-Reply-To: <556597@nixpkgs.nixlore.dev>
References: <556597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556597#issuecomment-5461416435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556597-to-release-26.05 origin/release-26.05
cd .worktree/backport-556597-to-release-26.05
git switch --create backport-556597-to-release-26.05
git cherry-pick -x 191e8084b53f9c01cc2321c122953fb3149af7a8
```
