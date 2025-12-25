From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.82.0 -> 7.83.0
Date: Thu, 25 Dec 2025 17:18:25 +0000
Message-ID: <474079.c3691616584@nixpkgs.nixlore.dev>
In-Reply-To: <474079@nixpkgs.nixlore.dev>
References: <474079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474079#issuecomment-3691616584
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474079-to-release-25.11 origin/release-25.11
cd .worktree/backport-474079-to-release-25.11
git switch --create backport-474079-to-release-25.11
git cherry-pick -x d2577f77e7103ac1fdb21d8130416a996a852c7c
```
