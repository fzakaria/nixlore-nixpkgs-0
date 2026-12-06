From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trzsz-ssh: 0.1.28 -> 0.1.29
Date: Sun, 06 Dec 2026 16:12:13 +0000
Message-ID: <598287.c7460520666@nixpkgs.nixlore.dev>
In-Reply-To: <598287@nixpkgs.nixlore.dev>
References: <598287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598287#issuecomment-7460520666
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598287-to-release-26.11 origin/release-26.11
cd .worktree/backport-598287-to-release-26.11
git switch --create backport-598287-to-release-26.11
git cherry-pick -x 465e8d6b95c19750684c9776ab972e171c091e11
```
