From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 2.0.3 -> 2.0.4
Date: Sat, 12 Sep 2026 16:36:16 +0000
Message-ID: <562234.c5647220921@nixpkgs.nixlore.dev>
In-Reply-To: <562234@nixpkgs.nixlore.dev>
References: <562234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562234#issuecomment-5647220921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562234-to-release-26.05 origin/release-26.05
cd .worktree/backport-562234-to-release-26.05
git switch --create backport-562234-to-release-26.05
git cherry-pick -x bf546038f89a0116b479f629f160422b9af06a06
```
