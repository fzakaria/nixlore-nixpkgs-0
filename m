From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qh3: 1.6.0 -> 1.7.0
Date: Wed, 25 Mar 2026 15:41:10 +0000
Message-ID: <503258.c4127633036@nixpkgs.nixlore.dev>
In-Reply-To: <503258@nixpkgs.nixlore.dev>
References: <503258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503258#issuecomment-4127633036
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503258-to-release-25.11 origin/release-25.11
cd .worktree/backport-503258-to-release-25.11
git switch --create backport-503258-to-release-25.11
git cherry-pick -x 8e420191799aa9700c5768c65057d096ae17c84f
```
