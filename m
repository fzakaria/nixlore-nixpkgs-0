From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix build with clang21
Date: Fri, 10 Apr 2026 17:03:02 +0000
Message-ID: <499396.c4225417727@nixpkgs.nixlore.dev>
In-Reply-To: <499396@nixpkgs.nixlore.dev>
References: <499396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499396#issuecomment-4225417727
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499396-to-release-25.11 origin/release-25.11
cd .worktree/backport-499396-to-release-25.11
git switch --create backport-499396-to-release-25.11
git cherry-pick -x 07625cbd87c1fd884c888f03b21fc8099b444e01 667483b8243d730a2dae726191e2394d2029ee67
```
