From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.12 -> 4.39.18
Date: Sat, 11 Apr 2026 16:14:15 +0000
Message-ID: <506399.c4229738961@nixpkgs.nixlore.dev>
In-Reply-To: <506399@nixpkgs.nixlore.dev>
References: <506399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506399#issuecomment-4229738961
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506399-to-release-25.11 origin/release-25.11
cd .worktree/backport-506399-to-release-25.11
git switch --create backport-506399-to-release-25.11
git cherry-pick -x a90d314ae62e93355c7ce691564e7c62c81ead81
```
