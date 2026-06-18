From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.16.0 -> 24.17.0
Date: Thu, 18 Jun 2026 06:50:34 +0000
Message-ID: <532877.c4738832283@nixpkgs.nixlore.dev>
In-Reply-To: <532877@nixpkgs.nixlore.dev>
References: <532877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532877#issuecomment-4738832283
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-532877-to-release-25.11 origin/release-25.11
cd .worktree/backport-532877-to-release-25.11
git switch --create backport-532877-to-release-25.11
git cherry-pick -x 70d5331f424b8ac532d312099c9a9246a63455b9
```
