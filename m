From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 8.4.0 -> 8.4.1
Date: Wed, 08 Apr 2026 09:24:36 +0000
Message-ID: <507829.c4205210899@nixpkgs.nixlore.dev>
In-Reply-To: <507829@nixpkgs.nixlore.dev>
References: <507829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507829#issuecomment-4205210899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507829-to-release-25.11 origin/release-25.11
cd .worktree/backport-507829-to-release-25.11
git switch --create backport-507829-to-release-25.11
git cherry-pick -x 8a989d94ee5133114cc117361d5130bbe660f3cc
```
