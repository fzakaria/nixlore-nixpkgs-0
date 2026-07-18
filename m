From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stanza: 1.13.0 -> 1.14.0
Date: Sat, 18 Jul 2026 16:52:04 +0000
Message-ID: <542714.c5012106652@nixpkgs.nixlore.dev>
In-Reply-To: <542714@nixpkgs.nixlore.dev>
References: <542714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542714#issuecomment-5012106652
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542714-to-release-26.05 origin/release-26.05
cd .worktree/backport-542714-to-release-26.05
git switch --create backport-542714-to-release-26.05
git cherry-pick -x e97166c7b0913eaffd21e04ffb05af2402d6fb30
```
