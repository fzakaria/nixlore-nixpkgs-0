From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase{,-gui}: 6.5.1 -> 6.6.3
Date: Sun, 20 Sep 2026 08:54:59 +0000
Message-ID: <497751.c5748795042@nixpkgs.nixlore.dev>
In-Reply-To: <497751@nixpkgs.nixlore.dev>
References: <497751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497751#issuecomment-5748795042
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-497751-to-release-26.05 origin/release-26.05
cd .worktree/backport-497751-to-release-26.05
git switch --create backport-497751-to-release-26.05
git cherry-pick -x 36e02c195b9b55bbd5ccc3b98b13f10ac4ce0dbd
```
