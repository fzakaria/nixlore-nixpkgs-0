From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.13.1 -> 1.14.1
Date: Tue, 24 Feb 2026 11:31:32 +0000
Message-ID: <493366.c3951077784@nixpkgs.nixlore.dev>
In-Reply-To: <493366@nixpkgs.nixlore.dev>
References: <493366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493366#issuecomment-3951077784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493366-to-release-25.11 origin/release-25.11
cd .worktree/backport-493366-to-release-25.11
git switch --create backport-493366-to-release-25.11
git cherry-pick -x 30add9edf173684304fa03d7730cec5352bd7c9a
```
