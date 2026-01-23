From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store-frontend: 2.15.94 -> 2.16.8
Date: Fri, 23 Jan 2026 14:38:47 +0000
Message-ID: <481711.c3790543308@nixpkgs.nixlore.dev>
In-Reply-To: <481711@nixpkgs.nixlore.dev>
References: <481711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481711#issuecomment-3790543308
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481711-to-release-25.11 origin/release-25.11
cd .worktree/backport-481711-to-release-25.11
git switch --create backport-481711-to-release-25.11
git cherry-pick -x ff5d2683e664fa37e332cde22f0f606ce2f52949
```
