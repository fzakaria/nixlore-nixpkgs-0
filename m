From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.21.3 -> 6.21.4
Date: Sat, 07 Nov 2026 01:52:17 +0000
Message-ID: <580153.c6700621172@nixpkgs.nixlore.dev>
In-Reply-To: <580153@nixpkgs.nixlore.dev>
References: <580153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580153#issuecomment-6700621172
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580153-to-release-26.05 origin/release-26.05
cd .worktree/backport-580153-to-release-26.05
git switch --create backport-580153-to-release-26.05
git cherry-pick -x 04f047f000271ef80fe69c260a27d2df254d0acd
```
