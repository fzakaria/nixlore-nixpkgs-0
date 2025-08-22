From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jocalsend: 1.6.1803 -> 1.6.18033
Date: Fri, 22 Aug 2025 13:26:42 +0000
Message-ID: <435645.c3214382923@nixpkgs.nixlore.dev>
In-Reply-To: <435645@nixpkgs.nixlore.dev>
References: <435645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435645#issuecomment-3214382923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435645-to-release-25.05 origin/release-25.05
cd .worktree/backport-435645-to-release-25.05
git switch --create backport-435645-to-release-25.05
git cherry-pick -x 1edc24ddd3b1f889ddbf5f22add9d328fd9b1471
```
